require "open3"
%w[prefix bsearch unionfind heap dijkstra segtree bit sparse tree misc].each do |f|
	require_relative "../src/joi/#{f}"
end

def check(name)
	yield
	puts "#{name} ok"
end

check("input") do
	src = File.expand_path("../src/joi/input.rb", __dir__)
	out, = Open3.capture2("ruby", "-e", "require #{src.dump}; n = ni; p na(n), ni", stdin_data: "3\n10 20 30\n7\n")
	raise unless out == "[10, 20, 30]\n7\n"
end

check("prefix") do
	raise unless prefix([3, 1, 4, 1, 5]) == [0, 3, 4, 8, 9, 14]
	t = prefix2d([[1, 2, 3], [4, 5, 6]])
	raise unless rect_sum(t, 0, 1, 2, 3) == 2 + 3 + 5 + 6
	raise unless imos(5, [[0, 2, 1], [1, 4, 2]]) == [1, 3, 2, 2, 0]
end

check("bsearch") do
	a = [1, 3, 3, 5, 8]
	raise unless lower_bound(a, 3) == 1 && upper_bound(a, 3) == 3 && lower_bound(a, 9) == 5
	raise unless count_range(a, 3, 6) == 3
	raise unless min_true(0, 100) { |x| x * x >= 50 } == 8
	raise unless max_true(0, 100) { |x| x * x <= 50 } == 7
end

check("unionfind") do
	u = UnionFind.new(5)
	u.unite(0, 1)
	u.unite(3, 4)
	u.unite(1, 4)
	raise unless u.same?(0, 3) && !u.same?(0, 2) && u.size(4) == 4
end

check("heap") do
	q = MinHeap.new
	a = Array.new(1000) { rand(10**6) }
	a.each { |x| q << x }
	b = []
	b << q.pop until q.empty?
	raise unless b == a.sort
end

check("dijkstra") do
	g = Array.new(4) { [] }
	[[0, 1, 4], [0, 2, 1], [2, 1, 2], [1, 3, 1], [2, 3, 5]].each do |a, b, c|
		g[a] << [b, c]
		g[b] << [a, c]
	end
	raise unless dijkstra(g, 0) == [0, 3, 1, 4]
	h = Array.new(4) { [] }
	[[0, 1, 1], [0, 2, 0], [2, 3, 0], [3, 1, 0]].each { |a, b, c| h[a] << [b, c] }
	raise unless bfs01(h, 0) == [0, 0, 0, 0]
	n = 200_000
	g = Array.new(n) { [] }
	(n - 1).times { |i| g[i] << [i + 1, rand(1..10**9)] }
	300_000.times { g[rand(n)] << [rand(n), rand(1..10**9)] }
	t = Time.now
	dijkstra(g, 0)
	STDERR.puts "  dijkstra N=2e5 M=5e5: #{(Time.now - t).round(2)}s"
end

check("segtree") do
	a = Array.new(50) { rand(100) }
	st = SegTree.new(a, Float::INFINITY) { |x, y| x < y ? x : y }
	200.times do
		i = rand(50)
		v = rand(100)
		a[i] = v
		st[i] = v
		l = rand(50)
		r = rand(l..50)
		raise unless st.prod(l, r) == (a[l...r].min || Float::INFINITY)
	end
	sum = SegTree.new(a, 0) { |x, y| x + y }
	100.times do
		l = rand(50)
		lim = rand(500)
		r = sum.max_right(l) { |s| s <= lim }
		e = l
		e += 1 while e < 50 && a[l..e].sum <= lim
		raise unless r == e
	end
end

check("bit") do
	a = Array.new(60) { rand(30) }
	raise unless inversions(a) == (0...60).sum { |i| (i + 1...60).count { |j| a[i] > a[j] } }
	b = BIT.new(10)
	[3, 3, 7, 1].each { |v| b.add(v, 1) }
	raise unless [1, 2, 3, 4].map { b.lower_bound(_1) } == [1, 3, 3, 7]
	raise unless b.range(2, 8) == 3
end

check("sparse") do
	a = Array.new(100) { rand(1000) }
	st = SparseTable.new(a) { |x, y| x < y ? x : y }
	300.times do
		l = rand(100)
		r = rand(l + 1..100)
		raise unless st.query(l, r) == a[l...r].min
	end
end

check("tree") do
	n = 200_000
	g = Array.new(n) { [] }
	(1...n).each do |v|
		g[v - 1] << v
		g[v] << v - 1
	end
	raise unless subtree_size(g)[0] == n
	g = Array.new(9) { [] }
	[[0, 1], [0, 2], [1, 3], [1, 4], [4, 5], [2, 6], [6, 7], [6, 8]].each do |a, b|
		g[a] << b
		g[b] << a
	end
	l = LCA.new(g)
	raise unless l.lca(5, 3) == 1 && l.lca(5, 8) == 0 && l.lca(7, 8) == 6 && l.dist(5, 7) == 6
	raise unless l.depth(5) == 3 && l.kth_parent(5, 2) == 1
end

check("misc") do
	c, v = compress([50, 10, 50, 30])
	raise unless c == [2, 0, 2, 1] && v == [10, 30, 50]
	a = Array.new(30) { rand(0..5) }
	bf = (0...30).sum { |l| (l...30).count { |r| a[l..r].sum <= 7 } }
	raise unless count_subarrays_le(a, 7) == bf
	d = grid_bfs(["..#", ".#.", "..."], 0, 0)
	raise unless d[1][2] == 5 && d[0][2] == -1
	b = subset_sums([3, 5, 7])
	raise unless b[8] == 1 && b[15] == 1 && b[11] == 0
	u = unbounded_sums([4, 6], 20)
	raise unless u[10] == 1 && u[14] == 1 && u[7] == 0
	raise unless interval_dp_example([1, 2, 3]) == 9
end
