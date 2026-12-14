## update: test0.rb
module M
  def read = (@x ||= 1)
end

class D
  extend M
  def self.get = @x
end

## update: test1.rb
class C
  extend M
end

## assert: test0.rb
module M
  def read: -> Integer
end
class D
  extend M
  def self.get: -> Integer
end

## update: test1.rb
class C
  extend M
  def self.set = (@x = "str")
end

## assert: test0.rb
module M
  def read: -> (Integer | String)
end
class D
  extend M
  def self.get: -> Integer
end

## update: test1.rb
class C
  extend M
end

## assert: test0.rb
module M
  def read: -> Integer
end
class D
  extend M
  def self.get: -> Integer
end

## update: test1.rb
class C
  extend M
  def self.set = (@x = "str")
end

## assert: test0.rb
module M
  def read: -> (Integer | String)
end
class D
  extend M
  def self.get: -> Integer
end

## update: test1.rb
class C
  def self.set = (@x = "str")
end

## assert: test0.rb
module M
  def read: -> Integer
end
class D
  extend M
  def self.get: -> Integer
end

## update: test1.rb
class C
  extend M
  def self.set = (@x = "str")
end

## assert: test0.rb
module M
  def read: -> (Integer | String)
end
class D
  extend M
  def self.get: -> Integer
end

## update: test1.rb
# C is gone

## assert: test0.rb
module M
  def read: -> Integer
end
class D
  extend M
  def self.get: -> Integer
end

## update: test1.rb
class C
  extend M
  def self.set = (@x = "str")
end

## assert: test0.rb
module M
  def read: -> (Integer | String)
end
class D
  extend M
  def self.get: -> Integer
end
