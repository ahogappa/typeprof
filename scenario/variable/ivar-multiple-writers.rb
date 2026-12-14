## update
module A
  def a = (@x = 1)
end

module B
  def b = (@x = "str")
end

class C
  include A
  include B
  def read = @x
end

class D
  include B
  include A
  def read = @x
end

class Base
  def base = (@x = :base)
end

class E < Base
  include A
  def read = @x
end

## assert
module A
  def a: -> Integer
end
module B
  def b: -> String
end
class C
  include A
  include B
  def read: -> (Integer | String)
end
class D
  include B
  include A
  def read: -> (Integer | String)
end
class Base
  def base: -> :base
end
class E < Base
  include A
  def read: -> (:base | Integer)
end
