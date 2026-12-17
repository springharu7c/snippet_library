# 木
Rubyは深い再帰でスタックが尽きるので非再帰で回す
## usage
```ruby
ord, par = tree_order(g, root = 0) # ordは根から近い順、parは親（根は-1）
l = LCA.new(g, root = 0)
l.lca(a, b)
l.dist(a, b)
l.depth(v)
l.kth_parent(v, k)
subtree_size(g, root = 0) # 木DPの型。ordを逆に回して子から親へ集める
```
