class SegTree
	def initialize(a0, e, &op)
		a = a0.is_a?(Array) ? a0 : Array.new(a0, e)
		@n = a.size
		@e = e
		@op = op
		@sz = 1
		@sz <<= 1 while @sz < @n
		@d = Array.new(2 * @sz, e)
		a.each_with_index { |x, i| @d[@sz + i] = x }
		(@sz - 1).downto(1) { |i| @d[i] = op.(@d[2 * i], @d[2 * i + 1]) }
	end

	def [](i) = @d[@sz + i]

	def []=(i, x)
		i += @sz
		@d[i] = x
		while (i >>= 1) > 0
			@d[i] = @op.(@d[2 * i], @d[2 * i + 1])
		end
	end

	def prod(l, r)
		sl = @e
		sr = @e
		l += @sz
		r += @sz
		while l < r
			if l.odd?
				sl = @op.(sl, @d[l])
				l += 1
			end
			if r.odd?
				r -= 1
				sr = @op.(@d[r], sr)
			end
			l >>= 1
			r >>= 1
		end
		@op.(sl, sr)
	end

	def all = @d[1]

	def max_right(l)
		return @n if l == @n
		l += @sz
		sm = @e
		loop do
			l >>= 1 while l.even?
			unless yield(@op.(sm, @d[l]))
				while l < @sz
					l *= 2
					if yield(@op.(sm, @d[l]))
						sm = @op.(sm, @d[l])
						l += 1
					end
				end
				return l - @sz
			end
			sm = @op.(sm, @d[l])
			l += 1
			break if (l & -l) == l
		end
		@n
	end
end
