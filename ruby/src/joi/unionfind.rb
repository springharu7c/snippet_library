class UnionFind
	def initialize(n)
		@p = Array.new(n, -1)
	end

	def find(x)
		r = x
		r = @p[r] while @p[r] >= 0
		while @p[x] >= 0
			nx = @p[x]
			@p[x] = r
			x = nx
		end
		r
	end

	def unite(a, b)
		a = find(a)
		b = find(b)
		return false if a == b
		a, b = b, a if @p[a] > @p[b]
		@p[a] += @p[b]
		@p[b] = a
		true
	end

	def same?(a, b) = find(a) == find(b)
	def size(x) = -@p[find(x)]
end
