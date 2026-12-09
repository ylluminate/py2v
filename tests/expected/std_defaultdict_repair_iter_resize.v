module main

import datatypes

fn main_func() {
	mut d := py2v_unsupported_defaultdict('`d` is used in `for key in d:`')
	d['a'] = 1
	for key in d {
		println(key)
		d['new']
	}
	println('survived')
}

fn main() {
	main_func()
}
