class WeightedDSU
	def initialize(n)
		@p = Array.new(n, -1)
		@w = Array.new(n, 0)
	end

	def root(x)
		p = @p[x]
		return x if p < 0
		r = root(p)
		@w[x] += @w[p]
		@p[x] = r
	end

	def weight(x)
		root(x)
		@w[x]
	end

	def diff(a, b)
		return nil unless root(a) == root(b)
		weight(b) - weight(a)
	end

	def unite(a, b, w)
		w += weight(a) - weight(b)
		a = root(a)
		b = root(b)
		return w == 0 if a == b
		if @p[a] > @p[b]
			a, b = b, a
			w = -w
		end
		@p[a] += @p[b]
		@p[b] = a
		@w[b] = w
		true
	end
end
