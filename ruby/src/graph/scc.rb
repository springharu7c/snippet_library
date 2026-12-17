# Source (CC0-1.0): https://github.com/universato/ac-library-rb/blob/main/lib/scc.rb
class SCC
	def initialize(n)
		@n = n
		@edges = Array.new(n) { [] }
	end

	def add_edge(from, to)
		unless 0 <= from && from < @n && 0 <= to && to < @n
			msg = "Wrong params: from=#{from} and to=#{to} must be in 0...#{@n}"
			raise ArgumentError.new(msg)
		end
		@edges[from] << to
		self
	end

	def add_edges(edges)
		edges.each { |from, to| add_edge(from, to) }
		self
	end

	def add(x, to = nil)
		to ? add_edge(x, to) : add_edges(x)
	end

	def scc
		gn, ids = scc_ids
		groups = Array.new(gn) { [] }
		ids.each_with_index { |id, i| groups[id] << i }
		groups
	end

	private

	def scc_ids
		no = 0
		vis = []
		low = Array.new(@n, 1 << 60)
		ord = Array.new(@n, -1)
		gn = 0
		(0...@n).each do |v|
			next if ord[v] != -1
			st = [[v, 0]]
			while (v, i = st.pop)
				if i == 0
					vis << v
					low[v] = ord[v] = no
					no += 1
				end
				while i < @edges[v].size
					u = @edges[v][i]
					i += 1
					if ord[u] == -1
						st << [v, i] << [u, 0]
						break 1
					end
				end and next
				low[v] = [low[v], @edges[v].map { |e| low[e] }.min || @n].min
				next if low[v] != ord[v]
				while (u = vis.pop)
					low[u] = @n
					ord[u] = gn
					break if u == v
				end
				gn += 1
			end
		end
		ord.map! { |e| gn - e - 1 }
		[gn, ord]
	end
end
