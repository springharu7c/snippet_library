require "open3"

def gen
	n = rand(1..8)
	"#{n}\n#{Array.new(n) { rand(1..10) }.join(' ')}\n"
end

if __FILE__ == $0 && ARGV.size == 2
	brute, solve = ARGV
	1000.times do |t|
		inp = gen
		a, = Open3.capture2("ruby", brute, stdin_data: inp)
		b, = Open3.capture2("ruby", solve, stdin_data: inp)
		next if a.split == b.split
		puts "ちがう入力（#{t}回目）:", inp, "brute: #{a}", "solve: #{b}"
		exit 1
	end
	puts "1000回一致"
end
