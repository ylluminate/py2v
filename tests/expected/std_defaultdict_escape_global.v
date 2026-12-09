@[has_globals]
module main

import datatypes

fn reset() {
	// global d: prefer mut parameter or struct field over __global
	d := {
		'z': 0
	}
}

fn main_func() {
	d['a'] = 1
	reset()
	println(d)
}

fn main() {
	mut d := py2v_unsupported_defaultdict('`d` is declared global')
	main_func()
}
