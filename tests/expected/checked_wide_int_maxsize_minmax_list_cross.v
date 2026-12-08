module main

import os
import arrays

@[noreturn]
fn py2v_integer_overflow1(site string, operation string) {
	flush_stdout()
	eprintln('py2v_integer_overflow: ${site}: ${operation} exceeds the V int range')
	exit(1)
}

@[inline]
fn py2v_integer_sub_i641(a i64, b i64, site string, operation string) i64 {
	max := i64(9223372036854775807)
	min := -max - 1
	if (b > 0 && a < min + b) || (b < 0 && a > max + b) { py2v_integer_overflow1(site, operation) }
	return a - b
}

fn main() {
	n := 3
	println(py2v_integer_sub_i641(arrays.max([i64(9223372036854775807), n]) or { panic('!') }, 1, 'checked_wide_int_maxsize_minmax_list_cross.py:4', 'subtraction'))
	pair := [n, 4]
	ends := [
		py2v_integer_sub_i641(py2v_integer_sub_i641(0, i64(9223372036854775807), 'checked_wide_int_maxsize_minmax_list_cross.py:6', 'negation'), 1, 'checked_wide_int_maxsize_minmax_list_cross.py:6', 'subtraction'),
		i64(9223372036854775807),
	]
	println((arrays.max(pair) or { panic('!') }).str() + ' ' + (py2v_integer_sub_i641(arrays.min(ends) or { panic('!') }, 1, 'checked_wide_int_maxsize_minmax_list_cross.py:7', 'subtraction')).str())
}
