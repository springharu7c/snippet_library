# ダイクストラ経路復元
非負重みで親配列も取得。g[v]=[[to,w],...]。  
prefix: `dijkstrapath`, `dijpath`
## usage
```ruby
d, pre = dijkstra_path(g, s)
path = restore_path(pre, s, t)
```
