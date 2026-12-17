# 最小ヒープ
Rubyには標準で無いので必須。要素は比較できるもの（整数、[距離, 頂点]など）  
最大ヒープは符号を反転して入れる
## usage
```ruby
q = MinHeap.new
q << x # push
q.pop # 最小を取り出す
q.top
q.size
q.empty?
```
