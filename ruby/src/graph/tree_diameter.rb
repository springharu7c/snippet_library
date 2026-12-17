def tree_diameter(g)
	far = ->(s) do
		d = Array.new(g.size, -1)
		d[s] = 0
		q = [s]
		q.each do |v|
			g[v].each do |to|
				next if d[to] >= 0
				d[to] = d[v] + 1
				q << to
			end
		end
		v = (0...g.size).max_by { |i| d[i] }
		[v, d[v]]
	end
	a, = far.call(0)
	b, len = far.call(a)
	[len, a, b]
end
