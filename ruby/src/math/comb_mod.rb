class CombMod
	def initialize(n, mod = 1_000_000_007)
		@mod = mod
		@f = Array.new(n + 1, 1)
		1.upto(n) { |i| @f[i] = @f[i - 1] * i % mod }
		@inv = Array.new(n + 1, 1)
		@inv[n] = @f[n].pow(mod - 2, mod)
		n.downto(1) { |i| @inv[i - 1] = @inv[i] * i % mod }
	end

	def c(n, r)
		return 0 if r < 0 || r > n
		@f[n] * @inv[r] % @mod * @inv[n - r] % @mod
	end

	def p(n, r)
		return 0 if r < 0 || r > n
		@f[n] * @inv[n - r] % @mod
	end
end
