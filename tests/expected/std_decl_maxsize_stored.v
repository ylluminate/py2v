module main

import os

@[noreturn]
fn py2v_integer_overflow1(site string, operation string) {
	flush_stdout()
	eprintln('py2v_integer_overflow: ${site}: ${operation} exceeds the V int range')
	exit(1)
}

@[inline]
fn py2v_integer_add_i641(a i64, b i64, site string, operation string) i64 {
	max := i64(9223372036854775807)
	min := -max - 1
	if (b > 0 && a > max - b) || (b < 0 && a < min - b) { py2v_integer_overflow1(site, operation) }
	return a + b
}

@[inline]
fn py2v_integer_sub_i641(a i64, b i64, site string, operation string) i64 {
	max := i64(9223372036854775807)
	min := -max - 1
	if (b > 0 && a < min + b) || (b < 0 && a > max + b) { py2v_integer_overflow1(site, operation) }
	return a - b
}

fn main() {
	n := i64(9223372036854775807)
	println(py2v_integer_add_i641(n, 1, 'std_decl_maxsize_stored.py:4', 'addition'))
	low := py2v_integer_sub_i641(py2v_integer_sub_i641(0, i64(9223372036854775807), 'std_decl_maxsize_stored.py:5', 'negation'), 1, 'std_decl_maxsize_stored.py:5', 'subtraction')
	println(py2v_integer_sub_i641(low, 1, 'std_decl_maxsize_stored.py:6', 'subtraction'))
}
