def tree_distance_sums(g, root = 0)
	n = g.size
	par = Array.new(n, -1)
	dep = Array.new(n, 0)
	ord = [root]
	par[root] = root
	ord.each do |v|
		g[v].each do |to|
			next if to == par[v]
			par[to] = v
			dep[to] = dep[v] + 1
			ord << to
		end
	end
	sz = Array.new(n, 1)
	ord.reverse_each do |v|
		sz[par[v]] += sz[v] if v != root
	end
	ans = Array.new(n, 0)
	ans[root] = dep.sum
	ord.each do |v|
		g[v].each do |to|
			next if to == par[v]
			ans[to] = ans[v] + n - 2 * sz[to]
		end
	end
	ans
end
