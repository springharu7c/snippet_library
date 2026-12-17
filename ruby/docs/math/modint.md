# modint
固定したmodで+,-,*,/,pow。除算は逆元が存在するときだけ。  
prefix: `modint`, `mint`
## usage
```ruby
ModInt.mod = 998_244_353
# x = ModInt(10); y = ModInt(3); z = x / y; puts z.to_i
# Do not change the modulus after creating values. For large loops, prefer Integer % mod.
```
