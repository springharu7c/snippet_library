class Doubling
	def initialize(f, max_k)
		@to = [f]
		while (1 << @to.size) <= max_k
			a = @to[-1]
			@to << Array.new(f.size) { |v| a[a[v]] }
		end
	end

	def jump(v, k)
		i = 0
		while k > 0
			v = @to[i][v] if k.odd?
			k >>= 1
			i += 1
		end
		v
	end
end
