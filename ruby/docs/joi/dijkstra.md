# ダイクストラ・0-1 BFS
heap.rbをrequire_relativeする。ヒープには距離*n+頂点の整数を入れるので速い  
N=2e5, M=5e5で0.6〜0.9秒くらい
## usage
```ruby
dist = dijkstra(g, s) # g[v] = [[to, cost], ...]。届かないところはFloat::INFINITY
dist = bfs01(g, s) # costが0か1のとき
```
