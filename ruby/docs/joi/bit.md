# BIT
0-indexed
## usage
```ruby
b = BIT.new(n)
b.add(i, x)
b.sum(i) # [0, i)の和
b.range(l, r) # [l, r)の和
b.lower_bound(w) # sum(i + 1) >= wとなる最小のi。値が全部非負のとき
# 多重集合として使うとw番目に小さい値が取れる
inversions(a) # 転倒数。aは0...nに座圧しておく
```
