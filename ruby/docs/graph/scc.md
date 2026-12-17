# scc
SCCをトポロジカル順で取得。O(V+E)。  
prefix: `scc`
## usage
```ruby
sc = SCC.new(n)
edges.each { |u, v| sc.add_edge(u, v) }
groups = sc.scc
comp = Array.new(n)
groups.each_with_index { |vs, i| vs.each { |v| comp[v] = i } }
```
