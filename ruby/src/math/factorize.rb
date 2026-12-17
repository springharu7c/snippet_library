def factorize(n)
	res = []
	p = 2
	while p * p <= n
		if n % p == 0
			k = 0
			while n % p == 0
				n /= p
				k += 1
			end
			res << [p, k]
		end
		p = p == 2 ? 3 : p + 2
	end
	res << [n, 1] if n > 1
	res
end
