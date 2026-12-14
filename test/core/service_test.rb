require_relative "../helper"
require "stringio"
require "tempfile"
require "tmpdir"

module TypeProf::Core
  class ServiceTest < Test::Unit::TestCase
    def test_runtime_error
      options = {}
      service = TypeProf::Core::Service.new(options)

      # Mocking an error while analyzing a file
      service.extend(Module.new do
        def update_rb_file(*)
          raise
        end
      end)

      Tempfile.create(["", ".rb"]) do |f|
        output = StringIO.new(+"")
        assert_raises(RuntimeError) { service.batch([f.path], output) }
        assert_equal("# error: #{f.path}\n", output.string)
      end
    end

    def test_add_workspace_reads_non_ascii_files_as_utf8
      with_non_ascii_workspace do |rb_dir, rbs_dir|
        with_default_external(Encoding::US_ASCII) do
          service = TypeProf::Core::Service.new({})
          service.add_workspace(rb_dir, rbs_dir)

          assert_match(/def bar: -> String/, service.dump_declarations(File.join(rb_dir, "foo.rb")))
        end
      end
    end

    def test_batch_reads_non_ascii_files_as_utf8
      with_non_ascii_workspace do |rb_dir, rbs_dir|
        with_default_external(Encoding::US_ASCII) do
          service = TypeProf::Core::Service.new({})
          output = StringIO.new(+"")
          files = [File.join(rbs_dir, "foo.rbs"), File.join(rb_dir, "foo.rb")]
          service.batch(files, output)
          assert_match(/def bar: -> String/, output.string)
        end
      end
    end

    def test_rbs_update_does_not_keep_old_declaration
      ["", "class Foo\n  def read = @name\nend\n"].each do |rb|
        service = TypeProf::Core::Service.new({})
        service.update_file("test.rb", rb)
        update = ->(i) do
          service.update_file("test.rbs", "class Foo\n  @name: #{ i.even? ? "String" : "Integer" }\nend\n")
        end

        10.times(&update)
        before = count_sig_type_nodes("test.rbs")
        100.times(&update)
        after = count_sig_type_nodes("test.rbs")

        # Two counts are compared, and with some room, because the GC may
        # keep a few nodes alive for a while. A leak keeps one per update.
        assert_operator(after - before, :<, 10)
      end
    end

    def test_ivar_that_is_gone_leaves_no_slot
      service = TypeProf::Core::Service.new({})
      service.update_file("test0.rb", <<~RUBY)
        class Base; end
        class Foo < Base
          include M
        end
        class Bar < Base
          include M
        end
      RUBY
      # Each edit renames an ivar that is read, one that is written and one that is declared
      update = ->(i) do
        service.update_file("test1.rb", "module M\n  def get = @r#{ i }\n  def set = @w#{ i } = 1\nend\n")
        service.update_file("test.rbs", "class Foo\n  @d#{ i }: Integer\nend\n")
      end

      10.times(&update)
      before = count_objects(IVarSlotBox)
      100.times(&update)
      after = count_objects(IVarSlotBox)

      assert_operator(after - before, :<, 10)
      assert_equal([], unused_ivars(service))
    end

    def test_ivar_entity_goes_with_include
      service = TypeProf::Core::Service.new({})
      update_ivars(service, "test0.rb", "module M\nend\n")

      # The read goes together with the include
      update_ivars(service, "test1.rb", "class C\n  include M\n  def get = @x\nend\n")
      assert_equal([:@x], ivars_of(service, [:M]))
      update_ivars(service, "test1.rb", "class C\nend\n")
      assert_equal([], ivars_of(service, [:M], [:C], [:Object], [:Kernel], [:BasicObject]))
      assert_equal(0, ivar_slots_of(service, [:M], [:C]))

      # The read stays
      update_ivars(service, "test1.rb", "class C\n  include M\n  def get = @x\nend\n")
      update_ivars(service, "test1.rb", "class C\n  def get = @x\nend\n")
      assert_equal([], ivars_of(service, [:M]))
      assert_equal([:@x], ivars_of(service, [:C]))
      assert_equal(1, ivar_slots_of(service, [:M], [:C]))
      update_ivars(service, "test1.rb", "class C\nend\n")
      assert_equal([], ivars_of(service, [:M], [:C], [:Object], [:Kernel], [:BasicObject]))
    end

    def test_ivar_entity_goes_with_extend
      service = TypeProf::Core::Service.new({})
      update_ivars(service, "test0.rb", "module M\nend\n")

      update_ivars(service, "test1.rb", "class C\n  extend M\n  def self.get = @x\nend\n")
      assert_equal([:@x], ivars_of(service, [:M]))
      update_ivars(service, "test1.rb", "class C\nend\n")
      assert_equal([], ivars_of(service, [:M], [:C], [:Object], [:Kernel], [:BasicObject]))
      assert_equal(0, ivar_slots_of(service, [:M], [:C]))

      update_ivars(service, "test1.rb", "class C\n  extend M\n  def self.get = @x\nend\n")
      update_ivars(service, "test1.rb", "class C\n  def self.get = @x\nend\n")
      assert_equal([], ivars_of(service, [:M]))
      assert_equal([:@x], ivars_of(service, [:C]))
      update_ivars(service, "test1.rb", "class C\nend\n")
      assert_equal([], ivars_of(service, [:M], [:C], [:Object], [:Kernel], [:BasicObject]))
    end

    def test_ivar_entity_goes_with_superclass
      service = TypeProf::Core::Service.new({})
      update_ivars(service, "test0.rb", "class Base\nend\nclass Other\nend\n")

      update_ivars(service, "test1.rb", "class C < Base\n  def get = @x\nend\n")
      assert_equal([:@x], ivars_of(service, [:Base]))
      # Another superclass, with the read kept
      update_ivars(service, "test1.rb", "class C < Other\n  def get = @x\nend\n")
      assert_equal([], ivars_of(service, [:Base]))
      assert_equal([:@x], ivars_of(service, [:Other]))
      # No superclass, with the read kept
      update_ivars(service, "test1.rb", "class C\n  def get = @x\nend\n")
      assert_equal([], ivars_of(service, [:Base], [:Other]))
      # The read goes together with the superclass
      update_ivars(service, "test1.rb", "class C < Base\n  def get = @x\nend\n")
      update_ivars(service, "test1.rb", "class C\nend\n")
      assert_equal([], ivars_of(service, [:Base], [:Other], [:C], [:Object], [:Kernel], [:BasicObject]))
      assert_equal(0, ivar_slots_of(service, [:Base], [:Other], [:C]))
    end

    def test_ivar_entity_stays_while_another_class_uses_it
      service = TypeProf::Core::Service.new({})
      update_ivars(service, "test0.rb", "module M\n  def set = (@y = 1)\nend\n")
      update_ivars(service, "test1.rb", "class C1\n  include M\n  def get = @x\nend\n")
      update_ivars(service, "test2.rb", "class C2\n  include M\n  def get = @x\n  def get_y = @y\nend\n")

      update_ivars(service, "test1.rb", "class C1\n  def get = @x\nend\n")
      assert_equal([:@y, :@x], ivars_of(service, [:M]))
      assert_equal("class C2\n  include M\n  def get: -> untyped\n  def get_y: -> Integer\nend", service.dump_declarations("test2.rb").chomp)

      # What is written or declared stays whoever goes
      update_ivars(service, "test2.rb", "class C2\nend\n")
      assert_equal([:@y], ivars_of(service, [:M]))
      update_ivars(service, "test1.rb", "class C1\nend\n")
      assert_equal([:@y], ivars_of(service, [:M]))
      assert_equal([], ivars_of(service, [:C1], [:C2]))
    end

    def test_ivar_comes_back_after_its_entity_is_dropped
      service = TypeProf::Core::Service.new({})
      update_ivars(service, "test0.rb", "module M\nend\n")
      update_ivars(service, "test1.rb", "class C\n  include M\n  def get = @x\nend\n")
      update_ivars(service, "test1.rb", "class C\nend\n")
      assert_equal([], ivars_of(service, [:M], [:C]))

      update_ivars(service, "test1.rb", "class C\n  include M\n  def get = @x\nend\n")
      update_ivars(service, "test0.rb", "module M\n  def set = (@x = 1)\nend\n")
      assert_equal("class C\n  include M\n  def get: -> Integer\nend", service.dump_declarations("test1.rb").chomp)

      update_ivars(service, "test0.rb", "module M\nend\n")
      update_ivars(service, "test1.rb", "class C\nend\n")
      assert_equal([], ivars_of(service, [:M], [:C]))
      update_ivars(service, "test0.rb", "module M\n  def get = @x\nend\n")
      update_ivars(service, "test1.rb", "class C\n  include M\n  def set = (@x = \"str\")\nend\n")
      assert_equal("module M\n  def get: -> String\nend", service.dump_declarations("test0.rb").chomp)
    end

    def test_ivar_entity_goes_with_unresolved_superclass
      service = TypeProf::Core::Service.new({})
      update_ivars(service, "test0.rb", "class Base\nend\n")
      update_ivars(service, "test1.rb", "class C < Base\n  def get = @x\n  def self.get = @y\nend\n")
      assert_equal([:@x, :@y], ivars_of(service, [:Base]))
      # Without Base, the singleton class of C is not below that of Object
      update_ivars(service, "test0.rb", "")
      update_ivars(service, "test0.rb", "class Base\nend\n")
      assert_equal([:@x, :@y], ivars_of(service, [:Base]))
      update_ivars(service, "test1.rb", "class C\nend\n")
      assert_equal([], ivars_of(service, [:Base], [:C], [:Object], [:Kernel], [:BasicObject], [:Module], [:Class]))
    end

    def test_ivar_of_former_ancestors_leaves_no_entity
      service = TypeProf::Core::Service.new({})
      update_ivars(service, "test0.rb", "module M\nend\nmodule N\nend\nclass Base\nend\n")
      # Each edit renames the ivar, and the ancestors go together with the read
      100.times do |i|
        update_ivars(service, "test1.rb", "class C < Base\n  include M\n  extend N\n  def get = @x#{ i }\n  def self.get = @y#{ i }\nend\n")
        update_ivars(service, "test1.rb", "class C\nend\n")
      end

      assert_equal([], ivars_of(service, [:M], [:N], [:Base], [:C], [:Object], [:Kernel], [:BasicObject]))
      assert_equal(0, ivar_slots_of(service, [:M], [:N], [:Base], [:C]))
    end

    private

    def update_ivars(service, path, code)
      service.update_file(path, code)
      assert_equal([], unused_ivars(service))
    end

    # The entities of ivars that nothing reads, writes, declares or depends on, in all the modules
    def unused_ivars(service)
      unused = []
      mods = [service.genv.resolve_cpath([])]
      visited = {}.compare_by_identity
      until mods.empty?
        mod = mods.pop
        next if visited[mod]
        visited[mod] = true
        [false, true].each do |singleton|
          mod.ivars[singleton].each do |name, ive|
            unused << [mod.cpath, singleton, name] if !ive.exist? && ive.read_boxes.empty?
          end
        end
        mods.concat(mod.inner_modules.values)
      end
      unused
    end

    # The names of the ivars that the modules keep an entity of
    def ivars_of(service, *cpaths)
      cpaths.flat_map do |cpath|
        mod = service.genv.resolve_cpath(cpath)
        mod.ivars[false].keys + mod.ivars[true].keys
      end
    end

    def ivar_slots_of(service, *cpaths)
      cpaths.sum do |cpath|
        mod = service.genv.resolve_cpath(cpath)
        mod.ivar_slots[false].size + mod.ivar_slots[true].size
      end
    end

    def count_objects(klass)
      GC.start
      ObjectSpace.each_object(klass).count
    end

    def count_sig_type_nodes(path)
      GC.start
      ObjectSpace.each_object(AST::SigTyNode).count {|node| node.lenv.path == path }
    end

    def with_non_ascii_workspace
      Dir.mktmpdir do |dir|
        rb_dir = File.join(dir, "lib")
        rbs_dir = File.join(dir, "sig")
        Dir.mkdir(rb_dir)
        Dir.mkdir(rbs_dir)
        File.write(File.join(rbs_dir, "foo.rbs"), "# 日本語コメント\nclass Foo\n  def bar: () -> String\nend\n", encoding: "UTF-8")
        File.write(File.join(rb_dir, "foo.rb"), "# 日本語コメント\nclass Foo\n  def bar = \"あ\"\nend\n", encoding: "UTF-8")
        yield rb_dir, rbs_dir
      end
    end
  end
end
