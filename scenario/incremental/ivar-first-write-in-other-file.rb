## update: test0.rb
class C
  def x = @x
end

class D < C
  def w = (@x = 1)
end

## assert: test0.rb
class C
  def x: -> Integer
end
class D < C
  def w: -> Integer
end

## update: test1.rb
class C
  def w2 = (@x = :a)
end

## assert: test0.rb
class C
  def x: -> (:a | Integer)
end
class D < C
  def w: -> Integer
end

## update: test1.rb
class C
end

## assert: test0.rb
class C
  def x: -> Integer
end
class D < C
  def w: -> Integer
end
