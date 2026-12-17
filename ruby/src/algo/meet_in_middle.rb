def subset_sum_le(a, k)
	n = a.size / 2
	x = [0]
	y = [0]
	a[0, n].each { |v| x += x.map { |s| s + v } }
	a[n..-1].each { |v| y += y.map { |s| s + v } }
	y.sort!
	ans = nil
	x.each do |s|
		i = (y.bsearch_index { |v| v > k - s } || y.size) - 1
		next if i < 0
		v = s + y[i]
		ans = v if ans.nil? || v > ans
	end
	ans
end
