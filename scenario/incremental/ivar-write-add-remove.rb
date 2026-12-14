## update: test0.rb
module Reader
  def read = @x
end

class C
  include Reader

  def initialize
    @x = 1
  end
end

## assert: test0.rb
module Reader
  def read: -> Integer
end
class C
  include Reader
  def initialize: -> void
end

## update: test1.rb
class C
  def set = (@x = "str")
end

## assert: test0.rb
module Reader
  def read: -> (Integer | String)
end
class C
  include Reader
  def initialize: -> void
end

## update: test1.rb
class C
end

## assert: test0.rb
module Reader
  def read: -> Integer
end
class C
  include Reader
  def initialize: -> void
end

## update: test1.rb
class C
  def set = (@x = "str")
end

## assert: test0.rb
module Reader
  def read: -> (Integer | String)
end
class C
  include Reader
  def initialize: -> void
end

## update: test1.rb
class C
  attr_writer :x
end

C.new.x = :sym

## assert: test0.rb
module Reader
  def read: -> (:sym | Integer)
end
class C
  include Reader
  def initialize: -> void
end

## update: test1.rb
class C
  extend Reader
  @x = 1.0
end

## assert: test0.rb
module Reader
  def read: -> (Float | Integer)
end
class C
  include Reader
  def initialize: -> void
end

## update: test1.rb
class C
  @x = 1.0
end

## assert: test0.rb
module Reader
  def read: -> Integer
end
class C
  include Reader
  def initialize: -> void
end
