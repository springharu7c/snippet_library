def edit_distance(a, b)
	dp = (0..b.size).to_a
	a.each_with_index do |x, i|
		nd = Array.new(b.size + 1, 0)
		nd[0] = i + 1
		b.each_with_index do |y, j|
			nd[j + 1] = [dp[j] + (x == y ? 0 : 1), dp[j + 1] + 1, nd[j] + 1].min
		end
		dp = nd
	end
	dp[-1]
end
