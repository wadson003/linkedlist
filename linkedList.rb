class LinkedList
  attr_reader :head

  def initialize
    @head = nil
  end

def append(value)
  new_node = Node.new(value)
  if @head.nil?
    @head = new_node
  else
    current = @head
    current = current.next_node until current.next_node.nil?
    current.next_node = new_node
  end
end

def prepend(value)
  @head = Node.new(value, @head)  
end

def size 
  count = 0
  current = @head
  until current.nil?
    count += 1
    current = current.next_node
  end
  count
end

def tail
  return nil if @head.nil?
  current = @head
  current = current.next_node until current.next_node.nil?
  current.value
end
def at(index)
  current = @head
  index.times do
    return nil if current.nil?
    current = current.next_node
  end
  current ? current.value : nil
end
def pop
  return nil if @head.nil?
    removed_node = @head
    @head = @head.next_node
    removed_node.value
end
def contains?(value)
  current = @head
  until current.nil?
    return true if current.value ==value
      current = current.next_node
  end
  false
end
def index(value)
  current = @head
  idx = 0
  until current.nil?
    return idx if current.value == value
    current = current.next_node
    idx += 1
  end
  nil
end
def to_s
  return ""if @head.nil?
    current = @head
    string = ""
    until current.nil?
      string += "(#{current.value}) ->"
      current = current.next_node
    end
    string + "nil"
end
end