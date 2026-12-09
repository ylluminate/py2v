module main

// TODO(py2v): no V equivalent for import string
// Provide one in python_to_v_import (types.v) or port the module.

fn main_func() {
	sizes := (fn () map[string]int {
		mut result := map[string]int{}
		for digits in ['ab', 'cde'] {
			result[digits] = digits.len_utf8()
		}
		return result
	}())
	println((sizes['ab']).str() + ' ' + (sizes['cde']).str())
}

fn main() {
	main_func()
}
