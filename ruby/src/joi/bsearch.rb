def lower_bound(a, x) = a.bsearch_index { |y| y >= x } || a.size
def upper_bound(a, x) = a.bsearch_index { |y| y > x } || a.size
def count_range(a, lo, hi) = lower_bound(a, hi) - lower_bound(a, lo)

def min_true(lo, hi, &ok) = (lo..hi).bsearch(&ok)

def max_true(lo, hi)
	return nil unless yield(lo)
	while hi - lo > 1
		mid = (lo + hi) / 2
		yield(mid) ? lo = mid : hi = mid
	end
	yield(hi) ? hi : lo
end
