require_relative "heap"

def dijkstra(g, s)
	n = g.size
	inf = Float::INFINITY
	dist = Array.new(n, inf)
	dist[s] = 0
	q = MinHeap.new
	q << s
	until q.empty?
		key = q.pop
		d, v = key.divmod(n)
		next if d > dist[v]
		g[v].each do |to, c|
			nd = d + c
			if nd < dist[to]
				dist[to] = nd
				q << nd * n + to
			end
		end
	end
	dist
end

def bfs01(g, s)
	n = g.size
	inf = Float::INFINITY
	dist = Array.new(n, inf)
	dist[s] = 0
	dq = [s]
	until dq.empty?
		v = dq.shift
		d = dist[v]
		g[v].each do |to, c|
			nd = d + c
			next unless nd < dist[to]
			dist[to] = nd
			c == 0 ? dq.unshift(to) : dq.push(to)
		end
	end
	dist
end
