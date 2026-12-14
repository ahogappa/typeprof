## update
module Read
  def read = @a
end

class Parent
  def initialize = (@a = "init")
end

class Child < Parent
  include Read
  attr_writer :a
end

c = Child.new
c.a = 42
c.read

module Read2
  def read = @a
end

class Parent2
  def initialize = (@a = "init")
end

class Child2 < Parent2
  include Read2

  def a=(v)
    @a = v
  end
end

c = Child2.new
c.a = 42
c.read

class Parent3
  def initialize = (@a = "init")
  def read = @a
end

class Child3 < Parent3
  attr_writer :a
end

Child3.new.a = 42

class Parent4
  def initialize = (@a = "init")
  def read = @a
end

class Child4 < Parent4
  attr_accessor :a
end

Child4.new.a = 42

## assert
module Read
  def read: -> (Integer | String)
end
class Parent
  def initialize: -> void
end
class Child < Parent
  include Read
  def a=: (Integer) -> Integer
end
module Read2
  def read: -> (Integer | String)
end
class Parent2
  def initialize: -> void
end
class Child2 < Parent2
  include Read2
  def a=: (Integer) -> Integer
end
class Parent3
  def initialize: -> void
  def read: -> (Integer | String)
end
class Child3 < Parent3
  def a=: (Integer) -> Integer
end
class Parent4
  def initialize: -> void
  def read: -> (Integer | String)
end
class Child4 < Parent4
  def a: -> (Integer | String)
  def a=: (Integer) -> (Integer | String)
end
