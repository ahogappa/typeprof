## update
module Reset
  def reset = (@x = nil)
end

class C
  include Reset
  extend Reset

  @x = "class"
  def self.class_value = @x

  def initialize = (@x = 1)
  def instance_value = @x
end

module Tagged
  def tag = @tag
  def untag = (@tag = nil)
end

class X
  include Tagged
  def initialize = (@tag = 1)
  def x = @tag
end

class Y
  include Tagged
  def initialize = (@tag = "str")
  def y = @tag
end

## assert
module Reset
  def reset: -> nil
end
class C
  include Reset
  extend Reset
  def self.class_value: -> String?
  def initialize: -> void
  def instance_value: -> Integer?
end
module Tagged
  def tag: -> (Integer | String)?
  def untag: -> nil
end
class X
  include Tagged
  def initialize: -> void
  def x: -> Integer?
end
class Y
  include Tagged
  def initialize: -> void
  def y: -> String?
end
