## update
module M
  def or_nil = (@a ||= 1)
  def or_false = (@b ||= 1)
  def and_nil = (@c &&= 1)
  def and_false = (@d &&= 1)
end

class D
  include M
  def init
    @a = nil
    @b = false
    @c = nil
    @d = false
  end
  def a = @a
  def b = @b
  def c = @c
  def d = @d
end

class C
  include M
  def init
    @a = "str"
    @b = "str"
    @c = "str"
    @d = "str"
  end
end

class Parent
  def memo = (@m ||= 1)
end

class Child1 < Parent
  def set = (@m = "str")
end

class Child2 < Parent
  def get = @m
end

## assert
module M
  def or_nil: -> (Integer | String)
  def or_false: -> (Integer | String | false)
  def and_nil: -> (Integer | String)?
  def and_false: -> (Integer | String | false)
end
class D
  include M
  def init: -> false
  def a: -> Integer?
  def b: -> (Integer | false)
  def c: -> Integer?
  def d: -> (Integer | false)
end
class C
  include M
  def init: -> String
end
class Parent
  def memo: -> (Integer | String)
end
class Child1 < Parent
  def set: -> String
end
class Child2 < Parent
  def get: -> Integer
end
