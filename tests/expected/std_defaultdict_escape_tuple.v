module main

import datatypes

fn main_func() {
	mut d := py2v_unsupported_defaultdict('`d` is used in `(d, 2)`')
	d['a'] = 1
	println([d, 2])
}

fn main() {
	main_func()
}
