## update
module Reader
  def read = @x
end

module Writer
  def write = (@y = :written)
end

module Both
  def set = (@z = nil)
  def get = @z
end

class C
  include Reader
  include Writer
  include Both

  def initialize
    @x = 1
    @z = "str"
  end

  def y = @y
  def z = @z
end

class D
  include Reader

  def initialize
    @x = :sym
  end
end

class E < D
end

module Nested
  include Reader
end

class F
  include Nested

  def initialize
    @x = 1.0
  end
end

module Counter
  def count = @count
end

class G
  extend Counter

  def self.reset = (@count = 0)
  def not_mine = (@count = "instance level")
end

## assert
module Reader
  def read: -> (:sym | Float | Integer)
end
module Writer
  def write: -> :written
end
module Both
  def set: -> nil
  def get: -> String?
end
class C
  include Reader
  include Writer
  include Both
  def initialize: -> void
  def y: -> :written
  def z: -> String?
end
class D
  include Reader
  def initialize: -> void
end
class E < D
end
module Nested
end
class F
  include Nested
  def initialize: -> void
end
module Counter
  def count: -> Integer
end
class G
  extend Counter
  def self.reset: -> Integer
  def not_mine: -> String
end
