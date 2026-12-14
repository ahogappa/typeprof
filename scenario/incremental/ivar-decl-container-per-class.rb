## update: test.rbs
module Items
  @data: Hash[Symbol, untyped]
  @xs: [untyped]
  @ys: { a: untyped }
end

## update: test0.rb
class A
  include Items

  def set
    @data[:v] = 1
    @xs[0] = 1
    @ys[:a] = 1
  end

  def data = @data[:v]
  def xs = @xs[0]
  def ys = @ys[:a]
end

## update: test1.rb
class B
  include Items

  def set
    @data[:v] = "str"
    @xs[0] = "str"
    @ys[:a] = "str"
  end

  def data = @data[:v]
  def xs = @xs[0]
  def ys = @ys[:a]
end

## assert: test0.rb
class A
  include Items
  def set: -> Integer
  def data: -> Integer
  def xs: -> Integer
  def ys: -> Integer
end

## assert: test1.rb
class B
  include Items
  def set: -> String
  def data: -> String
  def xs: -> String
  def ys: -> String
end

## update: test1.rb
# B is gone

## assert: test0.rb
class A
  include Items
  def set: -> Integer
  def data: -> Integer
  def xs: -> Integer
  def ys: -> Integer
end

## update: test1.rb
class B
  include Items

  def set
    @data[:v] = "str"
    @xs[0] = "str"
    @ys[:a] = "str"
  end

  def data = @data[:v]
  def xs = @xs[0]
  def ys = @ys[:a]
end

## assert: test0.rb
class A
  include Items
  def set: -> Integer
  def data: -> Integer
  def xs: -> Integer
  def ys: -> Integer
end

## assert: test1.rb
class B
  include Items
  def set: -> String
  def data: -> String
  def xs: -> String
  def ys: -> String
end

## update: test.rbs
module Items
  @data: Hash[String | Symbol, untyped]
  @xs: [untyped, untyped]
  @ys: { a: untyped, b: untyped }
end

## assert: test0.rb
class A
  include Items
  def set: -> Integer
  def data: -> Integer
  def xs: -> Integer
  def ys: -> Integer
end

## assert: test1.rb
class B
  include Items
  def set: -> String
  def data: -> String
  def xs: -> String
  def ys: -> String
end
