module main

import datatypes

fn main_func() {
	py2v_unsupported_defaultdict('defaultdict factory or initializer is not statically supported')
	println('${d.len} ${d}')
}

fn main() {
	main_func()
}
