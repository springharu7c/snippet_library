# snippet_library

競技プログラミング用ファイル  
VS Codeのスニペットもある  

---

## Ruby

### data

| 機能 | 実装 | ドキュメント |
|:--|:--:|:--:|
| Deque | [deque.rb](ruby/src/data/deque.rb) | [deque.md](ruby/docs/data/deque.md) |
| dsu重み付き | [weighted_dsu.rb](ruby/src/data/weighted_dsu.rb) | [weighted_dsu.md](ruby/docs/data/weighted_dsu.md) |
| 遅延セグ木 | [lazysegtree.rb](ruby/src/data/lazysegtree.rb) | [lazysegtree.md](ruby/docs/data/lazysegtree.md) |
| BIT区間加算 | [bit_range.rb](ruby/src/data/bit_range.rb) | [bit_range.md](ruby/docs/data/bit_range.md) |
| BIT二次元 | [bit2d.rb](ruby/src/data/bit2d.rb) | [bit2d.md](ruby/docs/data/bit2d.md) |
| 順序付き多重集合 | [sorted_multiset.rb](ruby/src/data/sorted_multiset.rb) | [sorted_multiset.md](ruby/docs/data/sorted_multiset.md) |
| ローリングハッシュ | [rolling_hash.rb](ruby/src/data/rolling_hash.rb) | [rolling_hash.md](ruby/docs/data/rolling_hash.md) |

### graph

| 機能 | 実装 | ドキュメント |
|:--|:--:|:--:|
| ダイクストラ経路復元 | [dijkstra_path.rb](ruby/src/graph/dijkstra_path.rb) | [dijkstra_path.md](ruby/docs/graph/dijkstra_path.md) |
| クラスカル | [kruskal.rb](ruby/src/graph/kruskal.rb) | [kruskal.md](ruby/docs/graph/kruskal.md) |
| トポソ | [toposort.rb](ruby/src/graph/toposort.rb) | [toposort.md](ruby/docs/graph/toposort.md) |
| 二部グラフ判定 | [bipartite.rb](ruby/src/graph/bipartite.rb) | [bipartite.md](ruby/docs/graph/bipartite.md) |
| 二部マッチング（Kuhn） | [kuhn.rb](ruby/src/graph/kuhn.rb) | [kuhn.md](ruby/docs/graph/kuhn.md) |
| 全方位木DP | [reroot_dist.rb](ruby/src/graph/reroot_dist.rb) | [reroot_dist.md](ruby/docs/graph/reroot_dist.md) |
| 木の直径 | [tree_diameter.rb](ruby/src/graph/tree_diameter.rb) | [tree_diameter.md](ruby/docs/graph/tree_diameter.md) |
| ダブリング | [doubling.rb](ruby/src/graph/doubling.rb) | [doubling.md](ruby/docs/graph/doubling.md) |
| scc | [scc.rb](ruby/src/graph/scc.rb) | [scc.md](ruby/docs/graph/scc.md) |

### math

| 機能 | 実装 | ドキュメント |
|:--|:--:|:--:|
| modint | [modint.rb](ruby/src/math/modint.rb) | [modint.md](ruby/docs/math/modint.md) |
| 素因数分解 | [factorize.rb](ruby/src/math/factorize.rb) | [factorize.md](ruby/docs/math/factorize.md) |
| 約数列挙 | [divisors.rb](ruby/src/math/divisors.rb) | [divisors.md](ruby/docs/math/divisors.md) |
| nCr | [comb_mod.rb](ruby/src/math/comb_mod.rb) | [comb_mod.md](ruby/docs/math/comb_mod.md) |

### algorithm

| 機能 | 実装 | ドキュメント |
|:--|:--:|:--:|
| Z | [z_algorithm.rb](ruby/src/algo/z_algorithm.rb) | [z_algorithm.md](ruby/docs/algo/z_algorithm.md) |
| LIS復元 | [lis_path.rb](ruby/src/algo/lis_path.rb) | [lis_path.md](ruby/docs/algo/lis_path.md) |
| LCS | [lcs.rb](ruby/src/algo/lcs.rb) | [lcs.md](ruby/docs/algo/lcs.md) |
| 編集距離 | [edit_distance.rb](ruby/src/algo/edit_distance.rb) | [edit_distance.md](ruby/docs/algo/edit_distance.md) |
| 半分全列挙 | [meet_in_middle.rb](ruby/src/algo/meet_in_middle.rb) | [meet_in_middle.md](ruby/docs/algo/meet_in_middle.md) |

### joi

| 機能 | 実装 | ドキュメント |
|:--|:--:|:--:|
| 高速入力 | [input.rb](ruby/src/joi/input.rb) | [input.md](ruby/docs/joi/input.md) |
| 累積和・いもす | [prefix.rb](ruby/src/joi/prefix.rb) | [prefix.md](ruby/docs/joi/prefix.md) |
| 二分探索 | [bsearch.rb](ruby/src/joi/bsearch.rb) | [bsearch.md](ruby/docs/joi/bsearch.md) |
| Union-Find | [unionfind.rb](ruby/src/joi/unionfind.rb) | [unionfind.md](ruby/docs/joi/unionfind.md) |
| 最小ヒープ | [heap.rb](ruby/src/joi/heap.rb) | [heap.md](ruby/docs/joi/heap.md) |
| ダイクストラ・0-1 BFS | [dijkstra.rb](ruby/src/joi/dijkstra.rb) | [dijkstra.md](ruby/docs/joi/dijkstra.md) |
| セグ木 | [segtree.rb](ruby/src/joi/segtree.rb) | [segtree.md](ruby/docs/joi/segtree.md) |
| BIT・転倒数 | [bit.rb](ruby/src/joi/bit.rb) | [bit.md](ruby/docs/joi/bit.md) |
| Sparse Table | [sparse.rb](ruby/src/joi/sparse.rb) | [sparse.md](ruby/docs/joi/sparse.md) |
| 木（非再帰DFS・LCA） | [tree.rb](ruby/src/joi/tree.rb) | [tree.md](ruby/docs/joi/tree.md) |
| 座圧・尺取りなど | [misc.rb](ruby/src/joi/misc.rb) | [misc.md](ruby/docs/joi/misc.md) |
| ランダムテスト | [stress.rb](ruby/src/joi/stress.rb) | [stress.md](ruby/docs/joi/stress.md) |

### etc

| 機能 | 実装 | ドキュメント |
|:--|:--:|:--:|
| VS Codeスニペット（114件） | [ruby.code-snippets](ruby/snippets/ruby.code-snippets) | [snippets.md](ruby/docs/snippets.md) |
| require_relative展開 | [tcat.sh](bin/tcat.sh) | — |
| テスト | [lib_test.rb](ruby/test/lib_test.rb) | — |
| テスト（joi） | [joi_test.rb](ruby/test/joi_test.rb) | — |

---

## Notes

- joi以外のsrcは、スニペットから定義の部分だけを切り出したもの。中身はスニペットと同じ
- 遅延セグ木は汎用版とクラスのみの2つのスニペットが同じ定義を使うので、1ファイルにまとめている
- ACLとついているものはac-library-rb（CC0）の移植。出典はファイル先頭のコメント
- joiはClaudeが書いたもの
- スニペットは`ruby.code-snippets`をVS Codeのユーザースニペットのフォルダ（Macなら`~/Library/Application Support/Code/User/snippets/`）に置く
- 提出するときは`bash bin/tcat.sh main.rb > submit.rb`でrequire_relativeを展開する
- `ruby ruby/test/lib_test.rb`、`ruby ruby/test/joi_test.rb`でテストが走る
- Ruby 3.3.6で確認
