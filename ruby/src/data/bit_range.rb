class BITRange
	def initialize(n)
		@n = n
		@a = Array.new(n + 2, 0)
		@b = Array.new(n + 2, 0)
	end

	def update(a, i, x)
		i += 1
		while i <= @n + 1
			a[i] += x
			i += i & -i
		end
	end

	def query(a, i)
		s = 0
		while i > 0
			s += a[i]
			i -= i & -i
		end
		s
	end

	def add(l, r, x)
		update(@a, l, x)
		update(@a, r, -x)
		update(@b, l, x * l)
		update(@b, r, -x * r)
	end

	def sum(r)
		r * query(@a, r) - query(@b, r)
	end

	def range(l, r) = sum(r) - sum(l)
end
