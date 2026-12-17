def lis_indices(a)
	d = []
	ix = []
	pre = Array.new(a.size, -1)
	a.each_with_index do |x, i|
		j = d.bsearch_index { |v| v >= x } || d.size
		pre[i] = ix[j - 1] if j > 0
		d[j] = x
		ix[j] = i
	end
	res = []
	unless ix.empty?
		i = ix[-1]
		while i >= 0
			res << i
			i = pre[i]
		end
	end
	res.reverse
end
