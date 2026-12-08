module main

import os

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

@[inline]
fn py2v_integer_add1(a int, b int, site string, operation string) int {
	max := int(9223372036854775807)
	min := -max - 1
	if (b > 0 && a > max - b) || (b < 0 && a < min - b) { py2v_integer_overflow1(site, operation) }
	return a + b
}

fn main() {
	high := i64(9223372036854775807)
	near := py2v_integer_sub_i641(high, 1, 'checked_wide_int_maxsize_derived_cross.py:4', 'subtraction')
	println(near.str() + ' ' + (py2v_integer_add1(int(py2v_integer_add_i641(near, 0, 'checked_wide_int_maxsize_derived_cross.py:5', 'addition')), 1, 'checked_wide_int_maxsize_derived_cross.py:5', 'addition')).str())
	println(py2v_integer_add1(int(py2v_integer_add_i641(near, 0, 'checked_wide_int_maxsize_derived_cross.py:6', 'addition')), 2, 'checked_wide_int_maxsize_derived_cross.py:6', 'addition'))
}
