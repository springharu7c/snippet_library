# Source (CC0-1.0): https://github.com/universato/ac-library-rb/blob/main/lib/priority_queue.rb
# Adapted: skip equal swaps, alias guard, debug to_s omitted; comparator returns Boolean
class PriorityQueue
	def initialize(ar = [], &comp)
		@heap = ar
		@comp = comp || proc { |x, y| x > y }
		heapify
	end

	def self.max(ar)
		new(ar)
	end

	def self.min(ar)
		new(ar) { |x, y| x < y }
	end

	def self.[](*ar, &comp)
		new(ar, &comp)
	end

	attr_reader :heap
	alias to_a heap

	def push(it)
		shift_down(0, @heap.push(it).size - 1)
		self
	end
	alias << push
	alias append push

	def pop
		z = @heap.pop
		return z if empty?
		ret = heap[0]
		heap[0] = z
		shift_up(0)
		ret
	end

	def get
		@heap[0]
	end
	alias top get
	alias first get

	def empty?
		@heap.empty?
	end

	def size
		@heap.size
	end

	private

	def heapify
		(@heap.size / 2 - 1).downto(0) { |i| shift_up(i) }
	end

	def shift_up(pos)
		ep = @heap.size
		sp = pos
		ni = @heap[pos]
		lc = 2 * pos + 1
		while lc < ep
			rc = lc + 1
			if rc < ep && @comp.call(@heap[rc], @heap[lc])
				lc = rc
			end
			@heap[pos] = @heap[lc]
			pos = lc
			lc = 2 * pos + 1
		end
		@heap[pos] = ni
		shift_down(sp, pos)
	end

	def shift_down(s1, pos)
		ni = @heap[pos]
		while pos > s1
			pp = (pos - 1) >> 1
			pa = @heap[pp]
			break unless @comp.call(ni, pa)
			@heap[pos] = pa
			pos = pp
		end
		@heap[pos] = ni
	end
end
HeapQueue = PriorityQueue unless defined?(HeapQueue)

def dijkstra_path(g, s)
	inf = Float::INFINITY
	d = Array.new(g.size, inf)
	pre = Array.new(g.size, -1)
	d[s] = 0
	pq = PriorityQueue.new { |x, y| (x <=> y) < 0 }
	pq.push([0, s])
	until pq.empty?
		dv, v = pq.pop
		next if dv != d[v]
		g[v].each do |to, w|
			nd = dv + w
			next if nd >= d[to]
			d[to] = nd
			pre[to] = v
			pq.push([nd, to])
		end
	end
	[d, pre]
end

def restore_path(pre, s, t)
	a = []
	v = t
	while v >= 0
		a << v
		break if v == s
		v = pre[v]
	end
	a[-1] == s ? a.reverse : nil
end
