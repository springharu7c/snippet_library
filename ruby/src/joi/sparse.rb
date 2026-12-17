class SparseTable
	def initialize(a, &op)
		@op = op
		@t = [a.dup]
		k = 1
		while (1 << k) <= a.size
			prev = @t[-1]
			h = 1 << (k - 1)
			@t << Array.new(a.size - (1 << k) + 1) { |i| op.(prev[i], prev[i + h]) }
			k += 1
		end
	end

	def query(l, r)
		k = (r - l).bit_length - 1
		@op.(@t[k][l], @t[k][r - (1 << k)])
	end
end
