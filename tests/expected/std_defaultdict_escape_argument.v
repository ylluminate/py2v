module main

import datatypes

fn show(x map[string]int) {
	println(x)
}

fn main_func() {
	mut d := py2v_unsupported_defaultdict('`d` is used in `show(d)`')
	d['a'] = 1
	show(d)
}

fn main() {
	main_func()
}
