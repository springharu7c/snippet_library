def kuhn(g, nr)
	match = Array.new(nr, -1)
	dfs = nil
	dfs = ->(v, seen) do
		g[v].each do |to|
			next if seen[to]
			seen[to] = true
			if match[to] == -1 || dfs.call(match[to], seen)
				match[to] = v
				return true
			end
		end
		false
	end
	g.size.times { |v| dfs.call(v, Array.new(nr, false)) }
	match
end
