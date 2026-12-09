@[has_globals]
module main

// TODO(py2v): no V equivalent for import string
// Provide one in python_to_v_import (types.v) or port the module.

fn setup() {
	// global digits: prefer mut parameter or struct field over __global
	digits := 'xyz'
}

fn main_func() {
	setup()
	println(digits)
}

fn main() {
	main_func()
}
