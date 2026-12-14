## update
class Base
  SNAPSHOT = @thing
  def self.thing = @thing
end

class Derived < Base
  @thing = 1
end

class Own
  @value = :own
  VALUE = @value
end

## assert
class Base
  SNAPSHOT: untyped
  def self.thing: -> Integer
end
class Derived < Base
end
class Own
  VALUE: :own
end
