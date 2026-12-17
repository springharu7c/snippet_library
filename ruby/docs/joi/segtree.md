# セグ木
モノイドを渡す非再帰版
## usage
```ruby
st = SegTree.new(n or a, e) { |x, y| op }
st[i] # 取得
st[i] = x # 更新
st.prod(l, r) # [l, r)の積
st.all
st.max_right(l) { |s| ... } # f(prod(l, r))が真である最大のr。fは単調
```
