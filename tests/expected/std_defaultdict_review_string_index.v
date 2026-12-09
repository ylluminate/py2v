module main

// TODO(py2v): no V equivalent for import string
// Provide one in python_to_v_import (types.v) or port the module.

fn main_func() {
	println((py2v_string_index1('0123456789', 0, none) or { panic(err) }))
	println((py2v_string_index1('0123456789', -1, none) or { panic(err) }))
	println(py2v_slice_step1('0123456789'.runes(), 1, 3, 1).string())
	println((py2v_string_index1('abcdefghijklmnopqrstuvwxyz', 0, none) or { panic(err) }).str() + ' ' + (py2v_string_index1('abcdefghijklmnopqrstuvwxyz', -1, none) or { panic(err) }).str() + ' ' + (py2v_slice_step1('abcdefghijklmnopqrstuvwxyz'.runes(), 1, 3, 1).string()).str())
}

fn py2v_string_index1(value string, index i64, index_error ?IError) !string {
	chars := value.runes()
	offset := if index < 0 { i64(chars.len) + index } else { index }
	if offset < 0 || offset >= i64(chars.len) {
		return index_error or { error('IndexError: string index out of range') }
	}
	return chars[int(offset)].str()
}

fn py2v_slice_step1[T](values []T, lower ?int, upper ?int, step int) []T {
	if step == 0 {
		panic('ValueError: slice step cannot be zero')
	}
	n := values.len
	min_index := if step < 0 { -1 } else { 0 }
	max_index := if step < 0 { n - 1 } else { n }
	mut start := if step < 0 { max_index } else { min_index }
	mut stop := if step < 0 { min_index } else { max_index }
	if bound := lower {
		offset := if bound < 0 { bound + n } else { bound }
		start = if offset < min_index {
			min_index
		} else if offset > max_index {
			max_index
		} else {
			offset
		}
	}
	if bound := upper {
		offset := if bound < 0 { bound + n } else { bound }
		stop = if offset < min_index {
			min_index
		} else if offset > max_index {
			max_index
		} else {
			offset
		}
	}
	mut result := []T{}
	for index := start; if step < 0 { index > stop } else { index < stop }; index += step {
		result << values[index]
		if (step < 0 && step <= stop - index) || (step > 0 && step >= stop - index) {
			break
		}
	}
	return result
}

fn main() {
	main_func()
}
