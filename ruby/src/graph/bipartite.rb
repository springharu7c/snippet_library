def bipartite(g)
	n = g.size
	col = Array.new(n, -1)
	n.times do |s|
		next if col[s] >= 0
		col[s] = 0
		q = [s]
		head = 0
		while head < q.size
			v = q[head]
			head += 1
			g[v].each do |to|
				if col[to] == -1
					col[to] = 1 - col[v]
					q << to
				elsif col[to] == col[v]
					return nil
				end
			end
		end
	end
	col
end
