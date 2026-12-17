# snippets
[ruby.code-snippets](../snippets/ruby.code-snippets)の一覧。全114件  
VS Codeのユーザースニペットのフォルダに置けば、どのRubyファイルでもprefixで呼べる  

## 基本
| 名前 | prefix | 説明 |
|:--|:--|:--|
| 2次元配列初期化 | `arr2d` `a2` | 行の共有を避けた2次元配列。 |
| カウントHash | `counter` `cnt` | Hash.new(0)で出現回数を数える。O(N)。 |
| Set（STL unordered_set相当） | `uset` | 標準ライブラリSetを初期化。 |
| 座標方向4・8 | `dirs` | グリッドの4方向と8方向。 |
| 多重キーでsort | `sortby` | 複合キー昇順ソート。 |
| lower_bound | `lowerbound` `lb` | ソート済配列でx以上となる最初の位置。O(logN)。 |
| upper_bound | `upperbound` `ub` | ソート済配列でxを超える最初の位置。O(logN)。 |
| equal_range | `equalrange` `erange` | 値xが現れる半開区間[l,r)。O(logN)。 |
| Deque（両端キュー） | `deque` | リングバッファによる両端キュー。push/popは償却O(1)。 |
| 座標圧縮（値→番号） | `compress` `coordcompress` `cc` | 重複除去・順位付与。O(NlogN)。 |
| 累積和1D | `prefixsum` `cum1d` `cum` | 半開区間[l,r)の和をO(1)で取得。 |
| 累積和2D | `prefixsum2d` `cum2d` `cum2` | 2次元半開長方形の和をO(1)で取得。前処理O(HW)。 |
| いもす法1D | `imos` `diffarray` | 区間[l,r)にxを加算し最後に確定。O(N+Q)。 |
| いもす法2D | `imos2d` `diff2d` | 長方形[y1,y2)×[x1,x2)加算。O(HW+Q)。 |
| ランレングス圧縮 | `rle` `runlength` | 連続する同値要素を[値,個数]でまとめる。O(N)。 |
| 尺取り法（汎用） | `twopointers` `slidingwindow` `shaku` | 単調な条件に対する尺取り。右端追加・左端除去・条件・答え更新を自分で記述。和の完成版はshakusum。 |
| 二分探索（答えを探索） | `bisect` `binarysearch` `bs` | 最小のtrue。checkの判定式、既知trueのokと既知falseのngを設定。 |
| 二分探索（浮動小数） | `bisectreal` | 単調条件でhiの側がtrue。固定反復回数で近似。 |
| 二分探索（最大のtrue） | `bsmax` `bisectmax` | 最大のtrue。checkの判定式、既知trueのokと既知falseのngを設定。 |
| 最大値・最小値を更新 | `chmax` | max/minを選択。 |
| 最小値を更新 | `chmin` | 最小値更新。 |
| 無限大・mod定数 | `infmod` | 無限大とmod。 |
| ハッシュグループ化 | `group` | group_byで分類。 |

## DP
| 名前 | prefix | 説明 |
|:--|:--|:--|
| 0/1ナップサック | `knapsack01` `dpknapsack` `knap` | 重さw・価値v、容量Wの最大価値。O(NW)。 |
| 個数無制限ナップサック | `knapsackunbounded` | 重さw・価値v、同品目を何度でも使用可。O(NW)。 |
| 部分和（ビットセットDP） | `subsetbit` `bitsetdp` | 非負整数の部分和判定。Rubyの多倍長整数をbitsetとして利用。 |
| 部分和（真偽1次元DP） | `subsetsum` `dpsubset` | 非負整数・目標K。O(NK)。 |
| 最長増加部分列（LIS長） | `lis` `longestincreasingsubsequence` | 狭義単調増加LIS。二分探索でO(NlogN)。 |
| 最長非減少部分列（LNDS） | `lnds` | 等しい値を許す最長非減少部分列。O(NlogN)。 |
| LIS（添字復元） | `lispath` | 狭義LISを添字列で復元。O(NlogN)。 |
| LCS（最長共通部分列長） | `lcs` | 2列のLCS長。メモリO(min(N,M))、時間O(NM)。 |
| 編集距離（レーベンシュタイン） | `editdistance` | 挿入・削除・置換回数の最小値。O(NM)。 |
| 区間DP（行列連鎖積） | `intervaldp` | 行列サイズp[i]×p[i+1]の最小スカラー乗算回数。O(N^3)。 |
| 1次元・最小化（配るDP） | `dp` `dpmin` `dp1d` | 配るDP。dp[i]から次状態への遷移を記述。終点n。 |
| 1次元・最大化（配るDP） | `dpmax` | 最大化。dp[i]から次状態への遷移を記述。 |
| 1次元・貰うDP | `dppull` | 貰うDP。dp[i]を過去の状態から計算。 |
| 1次元・数え上げ | `dpcount` | 数え上げ。必要なら遷移に剰余を追加。 |
| 2次元・最小化 | `dp2` `dp2d` | dp[i][j]を更新。0≦i≦n, 0≦j≦k。 |
| 2次元・最大化 | `dp2max` | dp[i][j]を更新。0≦i≦n, 0≦j≦k。 |
| ローリング配列・最大化 | `dproll` `dprolling` | 前層dpから次層ndpへ更新。スキップ可能ならその遷移も記述。 |
| 選択状態DP（直前と同じ選択不可） | `dpchoice` | Vacation型。a[i][j]がi日目の選択jの得点、n>=1。遷移を記述。 |
| グリッド・数え上げ | `dpgrid` `gridDP` | グリッドDP。移動方向・壁・modは問題に合わせる。 |
| ビットDP（集合・末尾頂点） | `bitdp` `dpbit` | 訪問済集合・末尾頂点の最小化。始点0、n>=1。終点条件は適宜変更。 |
| ナップサック（価値軸） | `dpvalue` `knapsackvalue` | 価値総和が小さく重量上限が大きいとき。O(NΣv)。 |
| ナップサック（ちょうど重量W） | `dpexact` `knapsackexact` | ちょうどWの最大価値。到達不可は負の無限大。 |
| 桁DP（tight・汎用状態） | `digitdp` `dpdigit` | tight=1は上限と一致、0は上限未満。状態数k。次状態と加算を記述。先頭0込み。 |
| 桁DP（tight・started・汎用状態） | `digitdplead` | started=1は非零桁出現後。次状態と加算を記述。正整数のみ数える。 |
| 区間DP（半開区間・分割） | `dpinterval` | 半開区間[l,r)をkで分割。単独要素の初期値は適宜変更。 |
| DAG DP（トポロジカル順） | `dpdag` | 重み付きDAG。ordはトポロジカル順、g[v]=[[to,w],...]。 |
| 木DP（子から親） | `dptree` `treedp` | treeparentで得た親par・探索順ordを使用。子の値から親を更新。 |
| メモ化再帰 | `dpmemo` `memodp` | 基底条件と再帰式を記述。深い再帰に注意。 |

## 探索
| 名前 | prefix | 説明 |
|:--|:--|:--|
| 部分集合全列挙（ビット） | `subsets` `bitenum` | 全2^N個の部分集合を列挙。O(N2^N)。 |
| 部分集合全列挙（部分マスク） | `submasks` | maskの部分マスクを大きい順に列挙。O(2^popcount)。 |
| 順列全列挙 | `permutation` | Array#permutationを利用。O(N!N)。 |
| 組合せ全列挙 | `combination` | Array#combinationでK個を列挙。 |
| 半分全列挙（部分和最大） | `mitm` `meetinmiddle` | 和がK以下となる最大部分和。負数も可。O(N2^(N/2))。 |
| DFS（反復・再帰不要） | `dfs` `dfsiter` | 隣接リストgから始点sで到達可能な頂点を列挙。O(V+E)。 |
| 再帰DFS（小規模向け） | `dfsrec` | 再帰DFS。深いグラフはSystemStackErrorに注意。 |
| BFS（グラフ最短距離） | `bfs` `bfsgraph` | 無重みグラフの最短距離。Array#shiftを使わない。O(V+E)。 |
| BFS（多始点） | `multibfs` | 複数の始点からの最短距離。O(V+E)。 |
| BFS（グリッド） | `bfsgrid` `gbfs` | 壁#、4方向で最短距離。始点sy,sx。O(HW)。 |
| BFS（経路復元） | `bfspath` | BFS距離と親配列。到達不可はpath=[]。 |

## グラフ
| 名前 | prefix | 説明 |
|:--|:--|:--|
| 隣接リスト（無向） | `graph` | 頂点0..N-1・辺[u,v]の無向グラフ。O(N+M)。 |
| 重み付き隣接リスト（無向） | `wgraph` | 辺[u,v,w]の無向重み付きグラフ。 |
| 重み付き隣接リスト（有向） | `digraph` | 辺[u,v,w]の有向重み付きグラフ。 |
| 重み付きUnion-Find | `weighteddsu` | ポテンシャル差weight(b)-weight(a)=wを管理。矛盾する既存制約はfalse。 |
| ダイクストラ法（経路復元） | `dijkstrapath` `dijpath` | 非負重みで親配列も取得。g[v]=[[to,w],...]。 |
| ワーシャル–フロイド法 | `floyd` `warshallfloyd` `wf` | 全点対最短路。負辺可、負閉路はd[i][i]<0。O(N^3)。 |
| クラスカル法（MST） | `kruskal` `mst` | 無向グラフの最小全域木。非連結ならnil。O(ElogE)。 |
| トポロジカルソート | `toposort` `topsort` | Kahn法。DAGなら長さNの順序、閉路があればnil。O(V+E)。 |
| 二部グラフ判定 | `bipartite` `twocolor` | 無向グラフの2彩色。成功時0/1色配列、失敗時nil。O(V+E)。 |
| 二部マッチング（Kuhn法） | `kuhn` | 小規模グラフ向け単純実装。O(VE)。gは左→右。 |
| 木の親・深さ・探索順 | `treeparent` `rootedtree` `tree` | 無向木を反復走査。親・深さ・親先順を取得。O(N)。 |
| 木DP（部分木サイズ） | `treesubsize` | 木の探索順ordと親parを使用。O(N)。 |
| 全方位木DP（距離総和） | `rerootdist` | 無向木の各頂点から全頂点への距離総和。O(N)。 |
| 木の直径（辺数） | `treediameter` `diam` | 無重み木に対する2回BFS。戻り値[直径,端点A,端点B]。O(N)。 |
| ダブリング（任意の遷移） | `doubling` `binarylifting` | f[v]を2^k回適用した遷移表。K回先へO(logK)。 |
| 無重み有向隣接リスト | `ugraph` `directedgraph` | 有向・無重み。edges=[u,v]、0-index。 |

## ACL
| 名前 | prefix | 説明 |
|:--|:--|:--|
| 遅延セグメント木（汎用） | `lazyop` `lazyseggeneric` | モノイドと作用を設定。composition(f,g)はf∘g。既定は区間加算・和。 |
| 遅延セグメント木（クラスのみ） | `lazylib` | クラス定義のみ。 |
| 強連結成分分解 | `scc` | SCCをトポロジカル順で取得。O(V+E)。 |
| Z Algorithm | `zalg` `zalgorithm` `zfunc` | 各接尾辞と先頭の最長共通接頭辞。O(N)。 |
| ModInt（剰余型） | `modint` `mint` | 固定したmodで+,-,*,/,pow。除算は逆元が存在するときだけ。 |

## データ構造
| 名前 | prefix | 説明 |
|:--|:--|:--|
| BIT（区間加算・区間和） | `bitrangesum` | 半開区間[l,r)加算と区間和をともにO(logN)。 |
| BIT（二次元） | `bit2d` | 2D点加算・半開矩形和O(logHlogW)。0-index。 |
| SortedMultiset（順序付き多重集合） | `sortedmultiset` `multiset` `orderedset` | 平方分割バケット。add/discard/lt/le/gt/ge/at/countを用意。償却O(√N)。 |
| 単調スタック（右側で初めて小さくなる添字） | `monostack` | 各iに対し右で最初にa[j]<a[i]となるjを求める。O(N)。 |
| スライド最小値（Deque） | `slidingmin` | 長さKの各連続区間の最小値をO(N)で計算。 |

## 数学
| 名前 | prefix | 説明 |
|:--|:--|:--|
| エラトステネスの篩 | `sieve` `eratosthenes` `prime` | N以下の素数を列挙。O(NloglogN)。 |
| 最小素因数篩（SPF） | `spf` `smallestprimefactor` | 各整数の最小素因数。素因数分解の前処理O(NloglogN)。 |
| SPFによる素因数分解 | `spffactor` | spf配列を用いて各値をO(logN)回程度で素因数分解。 |
| 試し割り素因数分解 | `factorize` `factor` | n=1も空配列。結果[[素数,指数],...]。O(√N)。 |
| 約数列挙 | `divisors` `divs` | 正整数nの約数をソートして返す。O(√N)。 |
| 繰り返し二乗法（mod累乗） | `modpow` `binpow` | Ruby標準Integer#pow(exp,mod)を使用。O(logexp)。 |
| 逆元（素数mod） | `modinv` `invprime` | modは素数、a%mod!=0。フェルマーの小定理でO(logmod)。 |
| 組合せnCr（素数mod） | `combmod` `ncr` | Nまでの階乗・逆階乗前計算。n<modが必要。クエリO(1)。 |
| 黄金分割探索（整数三分探索） | `ternary` | 整数範囲[l,r]の単峰な関数fを最大化。O(log範囲)評価。 |
| 最大公約数・最小公倍数 | `gcdlcm` | Ruby Integer#gcd,lcm。 |
| 正確な整数平方根・切り上げ除算 | `isqrt` | 浮動小数を使わずfloor(sqrt(n))。 |
| 切り上げ除算 | `ceildiv` | 整数a/bの切り上げ（b≠0）。 |

## 文字列
| 名前 | prefix | 説明 |
|:--|:--|:--|
| Rolling Hash（二法剰余） | `rollinghash` `hashstring` | 文字列の部分列ハッシュ[mod1,mod2]をO(1)取得。構築O(N)。 |

## 出力
| 名前 | prefix | 説明 |
|:--|:--|:--|
| 配列を改行区切りで出力 | `putsarr` | 配列を改行区切りで出力。 |

## JOI
| 名前 | prefix | 説明 |
|:--|:--|:--|
| 高速入力 | `jinput` `jin` | 全部読んで整数配列にし、ni・na(n)で先頭から取り出す。 |
| 累積和・2次元累積和・いもす法 | `jprefix` `jcum` | prefix・prefix2dとrect_sum・imos。すべて半開区間。 |
| 二分探索（関数版） | `jbsearch` `jbs` | lower_bound・upper_bound・count_range、答えの二分探索min_true・max_true。 |
| Union-Find | `juf` `junionfind` | サイズ付き、経路圧縮は反復。ならしO(α(N))。 |
| 最小ヒープ | `jheap` `jpq` | push・popはO(logN)。最大ヒープは符号を反転して入れる。 |
| ダイクストラ・0-1 BFS | `jdijkstra` `jdij` | g[v]=[[to,cost],...]。ヒープには距離*n+頂点の整数を入れる。MinHeap込みで単体動作。 |
| セグメント木 | `jseg` `jsegtree` | モノイドを渡す非再帰版。prod(l, r)は[l,r)、max_rightつき。 |
| BIT・転倒数 | `jbit` `jfenwick` | 0-indexed。sum(i)は[0,i)、lower_bound(w)で多重集合のw番目。inversions(a)は座圧済みの配列を渡す。 |
| Sparse Table | `jsparse` | 更新なしの区間min・maxをO(1)。query(l, r)は[l,r)。 |
| 木（非再帰DFS・LCA・部分木サイズ） | `jtree` `jlca` | 深い木でも落ちない非再帰。LCAはダブリング。 |
| 座圧・尺取り・グリッドBFS・ビット部分和・区間DP | `jmisc` | compress・count_subarrays_le・grid_bfs・subset_sums・unbounded_sums・interval_dp_example。 |
| ランダムテスト | `jstress` | ruby stress.rb brute.rb solve.rb で1000回突き合わせる。genは問題に合わせて書き換える。 |
