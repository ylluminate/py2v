module main

import datatypes

fn main_func() {
	mut d := py2v_unsupported_defaultdict('`d` is used in `\"{}\".format(d)`')
	d['a'] = 1
	println('${d}')
}

fn main() {
	main_func()
}
