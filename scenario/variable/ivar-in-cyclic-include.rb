## update
module A
  def a = @x
end

module B
  include A
  def b = (@x = 1)
end

module A
  include B
end

class C
  include A
  def c = @x
end

## assert
module A
  def a: -> Integer
end
module B
  def b: -> Integer
end
module A
end
class C
  include A
  def c: -> Integer
end
