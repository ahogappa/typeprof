## update: test0.rb
module M
  def read = (@x ||= 1)
end

class D
  include M
  def get = @x
end

## update: test1.rb
class C
  include M
end

## assert: test0.rb
module M
  def read: -> Integer
end
class D
  include M
  def get: -> Integer
end

## update: test1.rb
class C
  include M
  def set = (@x = "str")
end

## assert: test0.rb
module M
  def read: -> (Integer | String)
end
class D
  include M
  def get: -> Integer
end

## update: test1.rb
class C
  include M
end

## assert: test0.rb
module M
  def read: -> Integer
end
class D
  include M
  def get: -> Integer
end

## update: test1.rb
class C
  include M
  def set = (@x = "str")
end

## assert: test0.rb
module M
  def read: -> (Integer | String)
end
class D
  include M
  def get: -> Integer
end

## update: test1.rb
class C
  def set = (@x = "str")
end

## assert: test0.rb
module M
  def read: -> Integer
end
class D
  include M
  def get: -> Integer
end

## update: test1.rb
class C
  include M
  def set = (@x = "str")
end

## assert: test0.rb
module M
  def read: -> (Integer | String)
end
class D
  include M
  def get: -> Integer
end

## update: test1.rb
# C is gone

## assert: test0.rb
module M
  def read: -> Integer
end
class D
  include M
  def get: -> Integer
end

## update: test1.rb
class C
  include M
  def set = (@x = "str")
end

## assert: test0.rb
module M
  def read: -> (Integer | String)
end
class D
  include M
  def get: -> Integer
end
