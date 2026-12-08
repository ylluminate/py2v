module main

import datatypes

fn main_func() {
	d := py2v_unsupported_defaultdict('annotated defaultdict factory or initializer is not statically supported')
	println(d['x'])
}

fn main() {
	main_func()
}
