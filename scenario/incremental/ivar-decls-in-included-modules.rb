## update: test.rbs
module A
  @x: Integer
end

module B
  @x: String
end

## update: test0.rb
class C
  include A
  def read = @x
end

## update: test1.rb
class C
  include B
end

## assert: test0.rb
class C
  include A
  def read: -> (Integer | String)
end

## update: test0.rb
class C
  include A
  def read = @x
end
# a comment changes nothing

## assert: test0.rb
class C
  include A
  def read: -> (Integer | String)
end

## update: test1.rb
class C
end

## assert: test0.rb
class C
  include A
  def read: -> Integer
end

## update: test1.rb
class C
  include B
end

## assert: test0.rb
class C
  include A
  def read: -> (Integer | String)
end

## update: test.rbs
module A
  @x: Integer
end

module B
end

## assert: test0.rb
class C
  include A
  def read: -> Integer
end

## update: test.rbs
module A
  @x: Integer
end

module B
  @x: String
end

## assert: test0.rb
class C
  include A
  def read: -> (Integer | String)
end

## update: test.rbs
module A
  @x: Integer
end

module B
  @x: String
end

class C
  @x: Symbol
end

## assert: test0.rb
class C
  include A
  def read: -> Symbol
end

## update: test.rbs
module A
  @x: Integer
end

module B
  @x: String
end

## assert: test0.rb
class C
  include A
  def read: -> (Integer | String)
end

## update: test0.rb
class C
  include A
  def read = @x
end

## assert: test0.rb
class C
  include A
  def read: -> (Integer | String)
end
