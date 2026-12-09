module main

// TODO(py2v): no V equivalent for import string
// Provide one in python_to_v_import (types.v) or port the module.

fn main_func() {
	for ch in '0123456789'.split('') {
		println(ch)
	}
	for ch in py2v_slice_step1('abcdefghijklmnopqrstuvwxyz'.runes(), ?int(none), 3, 1).string().split('') {
		println(ch.str() + ' ' + ('abcdefghijklmnopqrstuvwxyz'.index(ch) or { panic('value not found') }).str())
	}
	println('0123456789'.split('').filter('135'.contains(it)).map(it))
	println(('0123456789'.split('')[..2]).str() + ' ' + ('0123456789'.split('').sorted()[0]).str() + ' ' + ('0123456789'.runes().reverse().map(it.str()).join('')).str())
	for i, ch in py2v_slice_step1('ABCDEFGHIJKLMNOPQRSTUVWXYZ'.runes(), ?int(none), 2, 1).string().split('') {
		println('${i} ${ch}')
	}
	println('0123456789! ${py2v_slice_step1('ABCDEFGHIJKLMNOPQRSTUVWXYZ'.runes(), ?int(none), 2, 1).string()}')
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
