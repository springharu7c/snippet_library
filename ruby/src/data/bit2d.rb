class BIT2D
	def initialize(h, w)
		@h, @w = h, w
		@a = Array.new(h + 1) { Array.new(w + 1, 0) }
	end

	def add(y, x, v)
		i = y + 1
		while i <= @h
			j = x + 1
			while j <= @w
				@a[i][j] += v
				j += j & -j
			end
			i += i & -i
		end
	end

	def sum(y, x)
		res = 0
		i = y
		while i > 0
			j = x
			while j > 0
				res += @a[i][j]
				j -= j & -j
			end
			i -= i & -i
		end
		res
	end

	def range(y1, x1, y2, x2)
		sum(y2, x2) - sum(y1, x2) - sum(y2, x1) + sum(y1, x1)
	end
end
