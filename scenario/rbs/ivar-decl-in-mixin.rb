## update: test.rbs
class C
  @x: Integer
end

module Declared
  @y: String
end

## update: test.rb
module Reader
  def read = @x
end

module Declared
  def declared = @y
end

class C
  include Reader
  include Declared

  def initialize
    @x = nil
    @y = nil
  end

  def y = @y
end

class Plain
  include Reader

  def initialize
    @x = :plain
  end
end

## assert: test.rb
module Reader
  def read: -> (:plain | Integer)
end
module Declared
  def declared: -> String
end
class C
  include Reader
  include Declared
  def initialize: -> void
  def y: -> String
end
class Plain
  include Reader
  def initialize: -> void
end

## update: test.rbs
class C
end

module Declared
end

## assert: test.rb
module Reader
  def read: -> :plain?
end
module Declared
  def declared: -> nil
end
class C
  include Reader
  include Declared
  def initialize: -> void
  def y: -> nil
end
class Plain
  include Reader
  def initialize: -> void
end

## update: test.rbs
class C
  @x: Integer
end

module Declared
  @y: String
end

## assert: test.rb
module Reader
  def read: -> (:plain | Integer)
end
module Declared
  def declared: -> String
end
class C
  include Reader
  include Declared
  def initialize: -> void
  def y: -> String
end
class Plain
  include Reader
  def initialize: -> void
end
