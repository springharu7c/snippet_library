def toposort(g)
	n = g.size
	deg = Array.new(n, 0)
	g.each { |es| es.each { |v| deg[v] += 1 } }
	q = []
	n.times { |v| q << v if deg[v] == 0 }
	head = 0
	while head < q.size
		v = q[head]
		head += 1
		g[v].each do |to|
			deg[to] -= 1
			q << to if deg[to] == 0
		end
	end
	q.size == n ? q : nil
end
