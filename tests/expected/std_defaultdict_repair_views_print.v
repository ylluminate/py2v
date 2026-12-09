module main

import datatypes

fn main_func() {
	mut d := py2v_unsupported_defaultdict('`d` is dictionary view would escape its iteration')
	d['a'] = 1
	println(d.keys())
}

fn main() {
	main_func()
}
