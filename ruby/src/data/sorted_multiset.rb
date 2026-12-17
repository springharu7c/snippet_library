class SortedMultiset
	B = 50
	R = 170

	def initialize(a = [])
		@size = a.size
		build(a.sort)
	end

	def build(a)
		n = a.size
		if n == 0
			@b = []
			return
		end
		k = ((n.to_f / B)**0.5).ceil
		@b = Array.new(k) { |i| a[n * i / k...n * (i + 1) / k] }
	end

	def bucket(x)
		@b.each { |b| return b if x <= b[-1] }
		@b[-1]
	end

	def add(x)
		if @size == 0
			@b = [[x]]
			@size = 1
			return
		end
		b = bucket(x)
		i = b.bsearch_index { |v| v >= x } || b.size
		b.insert(i, x)
		@size += 1
		build(@b.flatten) if b.size > @b.size * R
	end

	def discard(x)
		return false if @size == 0
		b = bucket(x)
		i = b.bsearch_index { |v| v >= x } || b.size
		return false if i == b.size || b[i] != x
		b.delete_at(i)
		@size -= 1
		if b.empty?
			build(@b.flatten)
		elsif @b.size > 1 && @size < @b.size * @b.size
			build(@b.flatten)
		end
		true
	end

	def include?(x) = count(x) > 0
	def size = @size
	def empty? = @size == 0

	def lt(x)
		@b.reverse_each do |b|
			i = (b.bsearch_index { |v| v >= x } || b.size) - 1
			return b[i] if i >= 0
		end
		nil
	end

	def le(x)
		@b.reverse_each do |b|
			i = (b.bsearch_index { |v| v > x } || b.size) - 1
			return b[i] if i >= 0
		end
		nil
	end

	def gt(x)
		@b.each do |b|
			i = b.bsearch_index { |v| v > x } || b.size
			return b[i] if i < b.size
		end
		nil
	end

	def ge(x)
		@b.each do |b|
			i = b.bsearch_index { |v| v >= x } || b.size
			return b[i] if i < b.size
		end
		nil
	end

	def at(i)
		i += @size if i < 0
		return nil unless i.between?(0, @size - 1)
		@b.each do |b|
			return b[i] if i < b.size
			i -= b.size
		end
	end

	def index(x)
		ans = 0
		@b.each do |b|
			return ans + (b.bsearch_index { |v| v >= x } || b.size) if b[-1] >= x
			ans += b.size
		end
		ans
	end

	def index_right(x)
		ans = 0
		@b.each do |b|
			return ans + (b.bsearch_index { |v| v > x } || b.size) if b[-1] > x
			ans += b.size
		end
		ans
	end

	def count(x) = index_right(x) - index(x)
end
