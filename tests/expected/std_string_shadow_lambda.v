module main

// TODO(py2v): no V equivalent for import string
// Provide one in python_to_v_import (types.v) or port the module.

fn main_func() {
	names := ['ab', 'cd']
	println(names.map(fn (digits string) string {
		return digits.to_upper()
	}))
}

fn main() {
	main_func()
}
