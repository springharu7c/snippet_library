class MinHeap
	def initialize
		@h = []
	end

	def size = @h.size
	def empty? = @h.empty?
	def top = @h[0]

	def push(x)
		h = @h
		i = h.size
		h << x
		while i > 0
			p = (i - 1) >> 1
			break if (h[p] <=> x) <= 0
			h[i] = h[p]
			i = p
		end
		h[i] = x
		self
	end
	alias << push

	def pop
		h = @h
		top = h[0]
		last = h.pop
		return top if h.empty?
		n = h.size
		i = 0
		while (c = 2 * i + 1) < n
			c += 1 if c + 1 < n && (h[c + 1] <=> h[c]) < 0
			break if (h[c] <=> last) >= 0
			h[i] = h[c]
			i = c
		end
		h[i] = last
		top
	end
end
