module main

import datatypes

fn main_func() {
	mut d := py2v_unsupported_defaultdict('`d` is declared nonlocal')
	d['a'] = 1
	py2v_capture1 := &d
	reset := fn [py2v_capture1] () {
		unsafe {
			(*py2v_capture1) = {
				'z': 0
			}
		}
	}
	reset()
	println(d)
}

fn main() {
	main_func()
}
