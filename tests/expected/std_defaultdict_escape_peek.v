module main

import datatypes

fn peek(x map[string]int) {
	println(x['zz'])
}

fn main_func() {
	d := py2v_unsupported_defaultdict('`d` is used in `peek(d)`')
	peek(d)
	println(d.len)
}

fn main() {
	main_func()
}
