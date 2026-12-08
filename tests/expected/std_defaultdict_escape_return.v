module main

import datatypes

fn make() map[string]int {
	mut d := py2v_unsupported_defaultdict('`d` is used in `return d`')
	d['a'] = 1
	return d
}

fn main_func() {
	println(make())
}

fn main() {
	main_func()
}
