class BIT
	def initialize(n)
		@n = n
		@d = Array.new(n + 1, 0)
	end

	def add(i, x)
		i += 1
		while i <= @n
			@d[i] += x
			i += i & -i
		end
	end

	def sum(i)
		s = 0
		while i > 0
			s += @d[i]
			i -= i & -i
		end
		s
	end

	def range(l, r) = sum(r) - sum(l)

	def lower_bound(w)
		return 0 if w <= 0
		x = 0
		k = 1
		k <<= 1 while k * 2 <= @n
		while k > 0
			if x + k <= @n && @d[x + k] < w
				w -= @d[x + k]
				x += k
			end
			k >>= 1
		end
		x
	end
end

def inversions(a)
	b = BIT.new(a.max + 1)
	c = 0
	a.each_with_index do |x, i|
		c += i - b.sum(x + 1)
		b.add(x, 1)
	end
	c
end
