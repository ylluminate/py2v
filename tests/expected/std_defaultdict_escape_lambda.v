module main

import datatypes

fn main_func() {
	mut d := py2v_unsupported_defaultdict('`d` is captured by a nested function or lambda')
	d['a'] = 1
	read := fn () string {
		return d['zz']
	}
	println('${read()} ${d.len}')
}

fn main() {
	main_func()
}
