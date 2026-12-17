# Source (CC0-1.0): https://github.com/universato/ac-library-rb/blob/main/lib/modint.rb
# Adapted: class modulus instead of global variables; gcd-based inverse for all moduli; negative zero and exponent corrected; no core class monkey patch; Ruby 3.x syntax
class ModInt < Numeric
	class << self
		attr_reader :mod

		def set_mod(mod)
			raise ArgumentError unless mod.is_a?(Integer) && mod >= 1
			@mod = mod
		end
		alias mod= set_mod

		def raw(val)
			x = allocate
			x.val = val.to_i
			x
		end

		def inv_gcd(a, b)
			a %= b
			return [b, 0] if a == 0
			s, t = b, a
			m0, m1 = 0, 1
			while t != 0
				u = s / t
				s -= t * u
				m0 -= m1 * u
				s, t = t, s
				m0, m1 = m1, m0
			end
			m0 += b / s if m0 < 0
			[s, m0]
		end
	end
	attr_accessor :val
	alias to_i val

	def initialize(val = 0)
		@val = val.to_i % ModInt.mod
	end

	def inc!
		@val += 1
		@val = 0 if @val == ModInt.mod
		self
	end

	def dec!
		@val = ModInt.mod if @val == 0
		@val -= 1
		self
	end

	def add!(o)
		@val = (@val + o.to_i) % ModInt.mod
		self
	end

	def sub!(o)
		@val = (@val - o.to_i) % ModInt.mod
		self
	end

	def mul!(o)
		@val = @val * o.to_i % ModInt.mod
		self
	end

	def div!(o)
		mul! inv_internal(o.to_i)
	end

	def +@ = self
	def -@ = ModInt.raw(-@val % ModInt.mod)

	def **(o)
		raise ArgumentError if o < 0
		ModInt.raw(@val.pow(o, ModInt.mod))
	end
	alias pow **

	def inv
		ModInt.raw(inv_internal(@val) % ModInt.mod)
	end

	def coerce(o)
		[ModInt.new(o), self]
	end

	def +(o) = dup.add!(o)
	def -(o) = dup.sub!(o)
	def *(o) = dup.mul!(o)
	def /(o) = dup.div!(o)
	def ==(o) = @val == o.to_i
	def pred = dup.add!(-1)
	def succ = dup.add!(1)
	def zero? = @val == 0
	def dup = ModInt.raw(@val)
	def to_int = @val
	def to_s = @val.to_s
	def inspect = "#{@val} mod #{ModInt.mod}"

	private

	def inv_internal(a)
		g, x = ModInt.inv_gcd(a, ModInt.mod)
		g == 1 ? x : raise(RangeError, 'no inverse')
	end
end
# Convenience conversion (adapted from core_ext; no Integer/String monkey patch).
# Source: https://github.com/universato/ac-library-rb/blob/main/lib/core_ext/modint.rb
def ModInt(val)
	ModInt.new(val)
end
