## update
class Base
  def x = @x
  def y = @y
end

class Sub1 < Base
  def initialize
    @x = 1
  end
end

class Sub2 < Base
  def initialize
    @x = "str"
    @y = :y
  end
end

class SubSub < Sub1
  def initialize
    @y = nil
  end
end

class Unrelated
  def initialize
    @x = 1.0
  end
end

class Object
  def top = @x
end

## assert
class Base
  def x: -> (Integer | String)
  def y: -> :y?
end
class Sub1 < Base
  def initialize: -> void
end
class Sub2 < Base
  def initialize: -> void
end
class SubSub < Sub1
  def initialize: -> void
end
class Unrelated
  def initialize: -> void
end
class Object < BasicObject
  def top: -> untyped
end
