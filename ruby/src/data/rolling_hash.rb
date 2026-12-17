class RollingHash
	M1 = 1_000_000_007
	M2 = 1_000_000_009
	BASE = 911_382_323

	def initialize(s)
		n = s.bytesize
		@h1 = Array.new(n + 1, 0)
		@h2 = Array.new(n + 1, 0)
		@p1 = Array.new(n + 1, 1)
		@p2 = Array.new(n + 1, 1)
		s.bytes.each_with_index do |c, i|
			@h1[i + 1] = (@h1[i] * BASE + c + 1) % M1
			@h2[i + 1] = (@h2[i] * BASE + c + 1) % M2
			@p1[i + 1] = @p1[i] * BASE % M1
			@p2[i + 1] = @p2[i] * BASE % M2
		end
	end

	def hash(l, r)
		n = r - l
		[(@h1[r] - @h1[l] * @p1[n]) % M1,
		 (@h2[r] - @h2[l] * @p2[n]) % M2]
	end
end
