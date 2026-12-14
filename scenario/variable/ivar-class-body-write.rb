## update
module Reader
  def read = @x
end

module Writer
  def write = (@by_module = :sym)
end

class Parent
  extend Writer
  @x = "parent"
  @only_parent = "parent"
  PARENT_X = @x

  def self.set = (@by_method = 1.0)
  def self.get = @x
end

class Child < Parent
  extend Reader
  @x = 1
  X = @x
  ONLY_PARENT = @only_parent
  BY_METHOD = @by_method
  BY_MODULE = @by_module
end

@top = 1

class Other
  def initialize = (@top = "str")
  def top = @top
end

TOP = @top

## assert
module Reader
  def read: -> Integer
end
module Writer
  def write: -> :sym
end
class Parent
  extend Writer
  PARENT_X: String
  def self.set: -> Float
  def self.get: -> (Integer | String)
end
class Child < Parent
  extend Reader
  X: Integer
  ONLY_PARENT: untyped
  BY_METHOD: Float
  BY_MODULE: :sym
end
class Other
  def initialize: -> void
  def top: -> String
end
TOP: Integer
