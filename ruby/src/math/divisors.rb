def divisors(n)
	a, b = [], []
	i = 1
	while i * i <= n
		if n % i == 0
			a << i
			b << n / i if i * i != n
		end
		i += 1
	end
	a + b.reverse
end
