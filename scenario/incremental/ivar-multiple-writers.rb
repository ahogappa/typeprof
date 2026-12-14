## update: test0.rb
module A
  def a = (@x = 1)
end

module B
  def b = (@x = "str")
end

class C
  include A
  def read = @x
end

## assert: test0.rb
module A
  def a: -> Integer
end
module B
  def b: -> String
end
class C
  include A
  def read: -> Integer
end

## update: test1.rb
class C
  include B
end

## assert: test0.rb
module A
  def a: -> Integer
end
module B
  def b: -> String
end
class C
  include A
  def read: -> (Integer | String)
end

## update: test0.rb
module A
  def a = (@x = 1)
end

module B
  def b = (@x = "str")
end

class C
  include A
  def read = @x
end
# a comment changes nothing

## assert: test0.rb
module A
  def a: -> Integer
end
module B
  def b: -> String
end
class C
  include A
  def read: -> (Integer | String)
end

## update: test1.rb
class C
end

## assert: test0.rb
module A
  def a: -> Integer
end
module B
  def b: -> String
end
class C
  include A
  def read: -> Integer
end

## update: test1.rb
class C
  include B
end

## assert: test0.rb
module A
  def a: -> Integer
end
module B
  def b: -> String
end
class C
  include A
  def read: -> (Integer | String)
end

## update: test1.rb
class C
end

## update: test0.rb
module A
  def a = (@x = 1)
end

module B
  def b = (@x = "str")
end

class C
  include B
  include A
  def read = @x
end

## assert: test0.rb
module A
  def a: -> Integer
end
module B
  def b: -> String
end
class C
  include B
  include A
  def read: -> (Integer | String)
end

## update: test0.rb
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

## assert: test0.rb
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
