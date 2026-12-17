# 二分探索
## usage
```ruby
lower_bound(a, x) # x以上の最初の位置
upper_bound(a, x) # xより大きい最初の位置
count_range(a, lo, hi) # lo <= y < hiの個数
min_true(lo, hi) { |x| ... } # 偽…偽真…真のとき最小の真。無ければnil
max_true(lo, hi) { |x| ... } # 真…真偽…偽のとき最大の真。loが偽ならnil
```
