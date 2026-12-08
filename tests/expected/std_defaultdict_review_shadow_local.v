module main

// TODO(py2v): no V equivalent for import string
// Provide one in python_to_v_import (types.v) or port the module.

fn main_func() {
	digits := 'xyz'
	println(digits)
	println((py2v_string_index1(digits, 0, none) or { panic(err) }).str() + ' ' + (if digits.contains('y') {
		'True'
	} else {
		'False'
	}).str())
}

fn py2v_string_index1(value string, index i64, index_error ?IError) !string {
	chars := value.runes()
	offset := if index < 0 { i64(chars.len) + index } else { index }
	if offset < 0 || offset >= i64(chars.len) {
		return index_error or { error('IndexError: string index out of range') }
	}
	return chars[int(offset)].str()
}

fn main() {
	main_func()
}
