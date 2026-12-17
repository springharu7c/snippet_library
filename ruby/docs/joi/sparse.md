# Sparse Table
更新なしの区間min/maxをO(1)。opは同じ要素を2回使ってよい演算
## usage
```ruby
st = SparseTable.new(a) { |x, y| x < y ? x : y }
st.query(l, r) # [l, r)、l < r
```
