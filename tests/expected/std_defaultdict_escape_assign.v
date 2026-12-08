module main

import datatypes

fn main_func() {
	mut d := py2v_unsupported_defaultdict('`d` is used in `other = d`')
	d['a'] = 1
	other := d
	println(other)
}

fn main() {
	main_func()
}
