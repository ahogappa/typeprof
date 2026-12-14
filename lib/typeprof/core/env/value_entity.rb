module TypeProf::Core
  class ValueEntity
    def initialize
      @decls = Set.empty
      @defs = Set.empty
      @read_boxes = Set.empty
      @vtx = Vertex.new(self)
    end

    attr_reader :decls, :defs, :read_boxes, :vtx

    # For an instance variable: what it holds in the objects of the module
    # and of its descendants, fed by their IVarSlotBoxes. @vtx stays the
    # writes made by the methods of the module itself.
    def desc_vtx
      @desc_vtx ||= Vertex.new(self)
    end

    def add_decl(decl)
      @decls << decl
    end

    def remove_decl(decl)
      @decls.delete(decl) || raise
    end

    # Re-run all read boxes that depend on this entity. Used when a
    # declaration is added or removed so that dependents (e.g. an
    # IVarReadBox that previously fell back to the inferred type) can
    # observe the new state.
    def on_decl_changed(genv)
      @read_boxes.each {|box| genv.add_run(box) }
    end

    def add_def(def_)
      @defs << def_
    end

    def remove_def(def_)
      @defs.delete(def_) || raise
    end

    def exist?
      !@decls.empty? || !@defs.empty?
    end

    def on_const_added(genv, cpath)
      unless exist?
        parent_mod = genv.resolve_cpath(cpath[0..-2])
        genv.add_static_eval_queue(:inner_modules_changed, [parent_mod, cpath[-1]])
      end
    end

    def on_const_removed(genv, cpath)
      unless exist?
        parent_mod = genv.resolve_cpath(cpath[0..-2])
        genv.add_static_eval_queue(:inner_modules_changed, [parent_mod, cpath[-1]])
      end
    end
  end
end
