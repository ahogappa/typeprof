## update: test.rbs
module Inner
  @x: Integer
end

module Outer
  @x: String
end

class Parent
  @y: Integer
end

module Mixin
  @y: String
end

class Own < Parent
  @y: Symbol
end

## update: test.rb
module Inner
end

module Outer
  include Inner
end

class UsesOuter
  include Outer
  def read = @x
end

class Parent
end

module Mixin
end

class Child < Parent
  include Mixin
  def read = @y
end

class Own < Parent
  include Mixin
  def read = @y
end

class GrandChild < Child
  def read_again = @y
end

## assert: test.rb
module Inner
end
module Outer
end
class UsesOuter
  include Outer
  def read: -> String
end
class Parent
end
module Mixin
end
class Child < Parent
  include Mixin
  def read: -> String
end
class Own < Parent
  include Mixin
  def read: -> Symbol
end
class GrandChild < Child
  def read_again: -> String
end
