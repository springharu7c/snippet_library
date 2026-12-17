class Deque
	def initialize
		@a = Array.new(8)
		@head = @size = 0
	end

	attr_reader :size
	def empty? = @size == 0

	def push_back(x)
		grow if @size == @a.size
		@a[(@head + @size) & (@a.size - 1)] = x
		@size += 1
		self
	end
	alias << push_back

	def push_front(x)
		grow if @size == @a.size
		@head = (@head - 1) & (@a.size - 1)
		@a[@head] = x
		@size += 1
		self
	end

	def pop_front
		return nil if empty?
		x = @a[@head]
		@a[@head] = nil
		@head = (@head + 1) & (@a.size - 1)
		@size -= 1
		x
	end

	def pop_back
		return nil if empty?
		@size -= 1
		i = (@head + @size) & (@a.size - 1)
		x = @a[i]
		@a[i] = nil
		x
	end

	def front = empty? ? nil : @a[@head]
	def back = empty? ? nil : @a[(@head + @size - 1) & (@a.size - 1)]

	private

	def grow
		old = @a
		@a = Array.new(old.size * 2)
		@size.times { |i| @a[i] = old[(@head + i) & (old.size - 1)] }
		@head = 0
	end
end
