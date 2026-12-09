module main

import datatypes

fn mark(s string) string {
	println(s)
	return s
}

fn main_func() {
	mut d := py2v_unsupported_defaultdict('`d` is subscript assignment may reverse evaluation order')
	d[mark('key')] = mark('value')
}

fn main() {
	main_func()
}
