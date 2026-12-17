# 遅延セグ木
## 遅延セグメント木（汎用）
モノイドと作用を設定。composition(f,g)はf∘g。既定は区間加算・和。  
prefix: `lazyop`, `lazyseggeneric`
```ruby
# S = [sum, length], F = additive delta
op = ->(x, y) { [x[0] + y[0], x[1] + y[1]] }
mapping = ->(f, x) { [x[0] + f * x[1], x[1]] }
composition = ->(f, g) { f + g } # f after g
seg = LazySegtree.new(a.map { |x| [x, 1] }, [0, 0], 0, op, mapping, composition)
# seg.apply(l, r, delta); seg.prod(l, r)[0]; seg[i][0]
```
## 遅延セグメント木（クラスのみ）
クラス定義のみ。  
prefix: `lazylib`
