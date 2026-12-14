## update: test0.rb
module Reader
  def read = @x
end

## assert: test0.rb
module Reader
  def read: -> untyped
end

## update: test1.rb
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

## update: test2.rb
class D < C
  def initialize
    @x = "str"
  end
end

class E
  def initialize
    @x = :unrelated
  end
end

## assert: test0.rb
module Reader
  def read: -> (Integer | String)
end

## update: test2.rb
class D
  def initialize
    @x = "str"
  end
end

class E
  include Reader

  def initialize
    @x = :related
  end
end

## assert: test0.rb
module Reader
  def read: -> (:related | Integer)
end

## update: test1.rb
class C
  def initialize
    @x = 1
  end
end

## assert: test0.rb
module Reader
  def read: -> :related
end

## update: test2.rb
class E
  include Reader
end

## assert: test0.rb
module Reader
  def read: -> untyped
end
