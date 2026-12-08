module main

import os

fn under() int {
	return py2v_integer_sub_i641(top(), 1, 'checked_wide_int_maxsize_return_derived_cross.py:5', 'subtraction')
}

fn top() int {
	return i64(9223372036854775807)
}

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

@[inline]
fn py2v_integer_add_i641(a i64, b i64, site string, operation string) i64 {
	max := i64(9223372036854775807)
	min := -max - 1
	if (b > 0 && a > max - b) || (b < 0 && a < min - b) { py2v_integer_overflow1(site, operation) }
	return a + b
}

fn main() {
	near := py2v_integer_sub_i641(top(), 1, 'checked_wide_int_maxsize_return_derived_cross.py:12', 'subtraction')
	println('${near} ${under()}')
	println(py2v_integer_add_i641(under(), 2, 'checked_wide_int_maxsize_return_derived_cross.py:14', 'addition'))
}
