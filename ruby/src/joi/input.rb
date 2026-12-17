INPUT = STDIN.read.split.map!(&:to_i)
$ip = 0

def ni
	v = INPUT[$ip]
	$ip += 1
	v
end

def na(n)
	a = INPUT[$ip, n]
	$ip += n
	a
end
