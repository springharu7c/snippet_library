def lcs_len(a, b)
	a = a.bytes if a.is_a?(String)
	b = b.bytes if b.is_a?(String)
	a, b = b, a if a.size < b.size
	dp = Array.new(b.size + 1, 0)
	a.each do |x|
		prev = 0
		b.each_with_index do |y, j|
			old = dp[j + 1]
			if x == y
				dp[j + 1] = prev + 1
			elsif dp[j] > dp[j + 1]
				dp[j + 1] = dp[j]
			end
			prev = old
		end
	end
	dp[-1]
end
