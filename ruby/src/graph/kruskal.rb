# Source (CC0-1.0): https://github.com/universato/ac-library-rb/blob/main/lib/dsu.rb
# Adapted: alias guard; merge/unite return leader, not Boolean
class DSU
	def initialize(n = 0)
		@n = n
		@parent_or_size = Array.new(n, -1)
	end

	attr_reader :parent_or_size, :n

	def merge(a, b)
		x = leader(a)
		y = leader(b)
		return x if x == y
		x, y = y, x if -@parent_or_size[x] < -@parent_or_size[y]
		@parent_or_size[x] += @parent_or_size[y]
		@parent_or_size[y] = x
	end
	alias unite merge

	def same?(a, b)
		leader(a) == leader(b)
	end
	alias same same?

	def leader(a)
		unless 0 <= a && a < @n
			raise ArgumentError.new, "#{a} is out of range (0...#{@n})"
		end
		@parent_or_size[a] < 0 ? a : (@parent_or_size[a] = leader(@parent_or_size[a]))
	end
	alias root leader
	alias find leader

	def [](a)
		if @n <= a
			@parent_or_size.concat([-1] * (a - @n + 1))
			@n = @parent_or_size.size
		end
		@parent_or_size[a] < 0 ? a : (@parent_or_size[a] = self[@parent_or_size[a]])
	end

	def size(a)
		-@parent_or_size[leader(a)]
	end

	def groups
		(0...@parent_or_size.size).group_by { |i| leader(i) }.values
	end

	def to_s
		"<#{self.class}: @n=#{@n}, #{@parent_or_size}>"
	end
end
UnionFind = DSU unless defined?(UnionFind)

def kruskal(n, edges)
	uf = DSU.new(n)
	sum = 0
	cnt = 0
	ch = []
	edges.sort_by { |u, v, w| w }.each do |u, v, w|
		next if uf.same?(u, v)
		uf.merge(u, v)
		sum += w
		cnt += 1
		ch << [u, v, w]
		break if cnt == n - 1
	end
	cnt == n - 1 ? [sum, ch] : nil
end
