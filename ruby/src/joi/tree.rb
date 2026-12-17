def tree_order(g, root = 0)
	n = g.size
	par = Array.new(n, -1)
	ord = []
	st = [root]
	par[root] = root
	until st.empty?
		v = st.pop
		ord << v
		g[v].each do |to|
			next if par[to] != -1
			par[to] = v
			st << to
		end
	end
	par[root] = -1
	[ord, par]
end

class LCA
	def initialize(g, root = 0)
		n = g.size
		ord, par = tree_order(g, root)
		@dep = Array.new(n, 0)
		ord.each { |v| @dep[v] = @dep[par[v]] + 1 if par[v] >= 0 }
		@lg = [1, n.bit_length].max
		@up = [par.map { |p| p < 0 ? root : p }]
		(@lg - 1).times do |k|
			u = @up[k]
			@up << u.map { |p| u[p] }
		end
	end

	def depth(v) = @dep[v]

	def kth_parent(v, k)
		@lg.times { |i| v = @up[i][v] if k[i] == 1 }
		v
	end

	def lca(a, b)
		a, b = b, a if @dep[a] < @dep[b]
		a = kth_parent(a, @dep[a] - @dep[b])
		return a if a == b
		(@lg - 1).downto(0) do |i|
			next if @up[i][a] == @up[i][b]
			a = @up[i][a]
			b = @up[i][b]
		end
		@up[0][a]
	end

	def dist(a, b) = @dep[a] + @dep[b] - 2 * @dep[lca(a, b)]
end

def subtree_size(g, root = 0)
	ord, par = tree_order(g, root)
	sz = Array.new(g.size, 1)
	ord.reverse_each { |v| sz[par[v]] += sz[v] if par[v] >= 0 }
	sz
end
