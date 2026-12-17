def prefix(a)
	s = Array.new(a.size + 1, 0)
	a.each_with_index { |x, i| s[i + 1] = s[i] + x }
	s
end

def prefix2d(g)
	h = g.size
	w = g[0].size
	s = Array.new(h + 1) { Array.new(w + 1, 0) }
	h.times do |i|
		row = g[i]
		si = s[i]
		si1 = s[i + 1]
		w.times { |j| si1[j + 1] = si1[j] + si[j + 1] - si[j] + row[j] }
	end
	s
end

def rect_sum(s, i1, j1, i2, j2) = s[i2][j2] - s[i1][j2] - s[i2][j1] + s[i1][j1]

def imos(n, segs)
	d = Array.new(n + 1, 0)
	segs.each do |l, r, v|
		d[l] += v
		d[r] -= v
	end
	1.upto(n) { |i| d[i] += d[i - 1] }
	d[0, n]
end
