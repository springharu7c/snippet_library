def compress(a)
	v = a.uniq.sort
	idx = {}
	v.each_with_index { |x, i| idx[x] = i }
	[a.map { |x| idx[x] }, v]
end

def count_subarrays_le(a, lim)
	r = 0
	s = 0
	cnt = 0
	a.size.times do |l|
		while r < a.size && s + a[r] <= lim
			s += a[r]
			r += 1
		end
		cnt += r - l
		r == l ? r += 1 : s -= a[l]
	end
	cnt
end

def grid_bfs(grid, si, sj)
	h = grid.size
	w = grid[0].size
	dist = Array.new(h) { Array.new(w, -1) }
	dist[si][sj] = 0
	q = [[si, sj]]
	head = 0
	while head < q.size
		i, j = q[head]
		head += 1
		[[1, 0], [-1, 0], [0, 1], [0, -1]].each do |di, dj|
			ni = i + di
			nj = j + dj
			next if ni < 0 || nj < 0 || ni >= h || nj >= w
			next if grid[ni][nj] == "#" || dist[ni][nj] >= 0
			dist[ni][nj] = dist[i][j] + 1
			q << [ni, nj]
		end
	end
	dist
end

def subset_sums(a)
	bits = 1
	a.each { |x| bits |= bits << x }
	bits
end

def unbounded_sums(a, cap)
	mask = (1 << (cap + 1)) - 1
	bits = 1
	a.each do |x|
		loop do
			nb = (bits | (bits << x)) & mask
			break if nb == bits
			bits = nb
		end
	end
	bits
end

def interval_dp_example(a)
	n = a.size
	s = [0]
	a.each { |x| s << s[-1] + x }
	dp = Array.new(n) { Array.new(n + 1, 0) }
	2.upto(n) do |len|
		0.upto(n - len) do |l|
			r = l + len
			dp[l][r] = (l + 1...r).map { |m| dp[l][m] + dp[m][r] }.min + s[r] - s[l]
		end
	end
	dp[0][n]
end
