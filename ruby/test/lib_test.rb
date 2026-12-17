srand 1

def check(name)
	yield
	puts "#{name} ok"
end

def lib(path) = load(File.expand_path("../src/#{path}.rb", __dir__))

check("lazysegtree") do
	lib "data/lazysegtree"
	a = Array.new(30) { rand(-20..20) }
	op = ->(x, y) { [x, y].min }
	mp = ->(f, x) { x + f }
	cp = ->(f, g) { f + g }
	st = LazySegtree.new(a, Float::INFINITY, 0, op, mp, cp)
	500.times do
		l = rand(30)
		r = rand(l + 1..30)
		if rand(2) == 0
			x = rand(-5..5)
			st.apply(l, r, x)
			(l...r).each { a[_1] += x }
		else
			raise unless st.prod(l, r) == a[l...r].min
		end
	end
end

check("sorted_multiset") do
	lib "data/sorted_multiset"
	ms = SortedMultiset.new
	ref = []
	500.times do
		x = rand(30)
		if rand(3) == 0
			ms.discard(x)
			i = ref.index(x)
			ref.delete_at(i) if i
		else
			ms.add(x)
			ref << x
		end
		raise unless ms.size == ref.size && ms.include?(x) == ref.include?(x)
		raise unless ms.lt(x) == ref.select { _1 < x }.max
		raise unless ms.ge(x) == ref.select { _1 >= x }.min
	end
end

check("deque") do
	lib "data/deque"
	d = Deque.new
	ref = []
	1000.times do
		case rand(4)
		when 0 then x = rand(100); d.push_back(x); ref.push(x)
		when 1 then x = rand(100); d.push_front(x); ref.unshift(x)
		when 2 then raise unless d.pop_front == ref.shift
		when 3 then raise unless d.pop_back == ref.pop
		end
		raise unless d.size == ref.size && d.front == ref.first && d.back == ref.last
	end
end

check("modint") do
	lib "math/modint"
	ModInt.mod = 998_244_353
	x = ModInt(10) / ModInt(3)
	raise unless (x * 3).to_i == 10
	raise unless (ModInt(2)**10).to_i == 1024 && (-ModInt(1)).to_i == 998_244_352
end

check("scc") do
	lib "graph/scc"
	sc = SCC.new(5)
	[[0, 1], [1, 2], [2, 0], [2, 3], [3, 4], [4, 3]].each { |u, v| sc.add_edge(u, v) }
	raise unless sc.scc.map(&:sort) == [[0, 1, 2], [3, 4]]
end

check("z_algorithm") do
	lib "algo/z_algorithm"
	s = "aabaaab"
	z = z_algorithm(s)
	exp = (0...s.size).map { |i| k = 0; k += 1 while i + k < s.size && s[k] == s[i + k]; k }
	raise unless z == exp
end

check("factorize / divisors") do
	lib "math/factorize"
	lib "math/divisors"
	1.upto(300) do |n|
		raise unless divisors(n).sort == (1..n).select { n % _1 == 0 }
	end
	f = factorize(360)
	raise unless f.map { |p, e| p**e }.inject(:*) == 360
end

check("dp") do
	lib "algo/lcs"
	lib "algo/edit_distance"
	lib "algo/lis_path"
	raise unless lcs_len("abcbdab", "bdcaba") == 4
	raise unless edit_distance("kitten".chars, "sitting".chars) == 3
	a = [3, 1, 4, 1, 5, 9, 2, 6]
	ids = lis_indices(a)
	raise unless ids.size == 4 && ids.each_cons(2).all? { |i, j| i < j && a[i] < a[j] }
end


check("bit_range / bit2d") do
	lib "data/bit_range"
	a = Array.new(30, 0)
	b = BITRange.new(30)
	300.times do
		l = rand(30)
		r = rand(l + 1..30)
		if rand(2) == 0
			x = rand(-9..9)
			b.add(l, r, x)
			(l...r).each { |i| a[i] += x }
		else
			raise unless b.range(l, r) == a[l...r].sum
		end
	end
	lib "data/bit2d"
	g = Array.new(6) { Array.new(7, 0) }
	t = BIT2D.new(6, 7)
	200.times do
		y = rand(6)
		x = rand(7)
		v = rand(-9..9)
		t.add(y, x, v)
		g[y][x] += v
		y1 = rand(6)
		y2 = rand(y1..6)
		x1 = rand(7)
		x2 = rand(x1..7)
		raise unless t.range(y1, x1, y2, x2) == (y1...y2).sum { |i| g[i][x1...x2].sum }
	end
end

check("graph / other") do
	lib "data/weighted_dsu"
	u = WeightedDSU.new(4)
	u.unite(0, 1, 5)
	u.unite(1, 2, 3)
	raise unless u.diff(0, 2) == 8 && u.diff(2, 0) == -8
	lib "data/rolling_hash"
	h = RollingHash.new("abcabc")
	raise unless h.hash(0, 3) == h.hash(3, 6) && h.hash(0, 3) != h.hash(1, 4)
	lib "graph/bipartite"
	raise unless bipartite([[1], [0, 2], [1]]) == [0, 1, 0] && bipartite([[1, 2], [0, 2], [0, 1]]).nil?
	lib "graph/dijkstra_path"
	d, pre = dijkstra_path([[[1, 4], [2, 1]], [[3, 1]], [[1, 2], [3, 5]], []], 0)
	raise unless d == [0, 3, 1, 4] && restore_path(pre, 0, 3) == [0, 2, 1, 3]
	lib "graph/doubling"
	raise unless Doubling.new([1, 2, 3, 0], 10).jump(0, 5) == 1
	lib "graph/kruskal"
	raise unless kruskal(3, [[0, 1, 5], [1, 2, 1], [0, 2, 2]])[0] == 3
	lib "graph/kuhn"
	raise unless kuhn([[0, 1], [0]], 2).compact.size == 2
	lib "graph/reroot_dist"
	raise unless tree_distance_sums([[1], [0, 2], [1]]) == [3, 2, 3]
	lib "graph/toposort"
	raise unless toposort([[1], [2], []]) == [0, 1, 2] && toposort([[1], [0]]).nil?
	lib "graph/tree_diameter"
	raise unless tree_diameter([[1], [0, 2, 3], [1], [1]])[0] == 2
	lib "math/comb_mod"
	c = CombMod.new(10)
	raise unless c.c(5, 2) == 10 && c.p(5, 2) == 20
	lib "algo/meet_in_middle"
	a = Array.new(12) { rand(1..50) }
	k = rand(100..300)
	best = (0...(1 << 12)).map { |m| (0...12).sum { |i| m[i] == 1 ? a[i] : 0 } }.select { _1 <= k }.max
	raise unless subset_sum_le(a, k) == best
end
