module main

fn defaultdict(x int) int {
	return x + 1
}

fn main_func() {
	println(defaultdict(2))
	two := 2
	println(defaultdict(two))
}

fn main() {
	main_func()
}
