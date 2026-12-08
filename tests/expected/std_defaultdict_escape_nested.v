module main

import datatypes

fn main_func() {
	mut d := py2v_unsupported_defaultdict('`d` is captured by a nested function or lambda')
	d['a'] = 1
	py2v_capture1 := &d
	read := fn [py2v_capture1] () int {
		return (*py2v_capture1)['zz']
	}
	println('${read()} ${d.len}')
}

fn main() {
	main_func()
}
