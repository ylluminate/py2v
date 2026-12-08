module main

import os

fn near() int {
	return py2v_integer_sub1(above(), 2, 'checked_wide_int_maxsize_derived_fit.py:6', 'subtraction')
}

fn above() int {
	return i64(9223372036854775807)
}

fn below() int {
	return py2v_integer_sub_i641(0, i64(9223372036854775807), 'checked_wide_int_maxsize_derived_fit.py:14', 'negation')
}

@[noreturn]
fn py2v_integer_overflow1(site string, operation string) {
	flush_stdout()
	eprintln('py2v_integer_overflow: ${site}: ${operation} exceeds the V int range')
	exit(1)
}

@[inline]
fn py2v_integer_sub1(a int, b int, site string, operation string) int {
	max := int(9223372036854775807)
	min := -max - 1
	if (b > 0 && a < min + b) || (b < 0 && a > max + b) { py2v_integer_overflow1(site, operation) }
	return a - b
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
	low := py2v_integer_sub_i641(py2v_integer_sub_i641(0, i64(9223372036854775807), 'checked_wide_int_maxsize_derived_fit.py:17', 'negation'), 1, 'checked_wide_int_maxsize_derived_fit.py:17', 'subtraction')
	flipped := py2v_integer_sub_i641(0, py2v_integer_sub_i641(i64(9223372036854775807), 1, 'checked_wide_int_maxsize_derived_fit.py:18', 'subtraction'), 'checked_wide_int_maxsize_derived_fit.py:18', 'negation')
	lo, hi := py2v_integer_sub_i641(0, i64(9223372036854775807), 'checked_wide_int_maxsize_derived_fit.py:19', 'negation'), i64(9223372036854775807)
	println(low.str() + ' ' + (py2v_integer_add_i641(low, 1, 'checked_wide_int_maxsize_derived_fit.py:20', 'addition')).str() + ' ' + flipped.str() + ' ' + (py2v_integer_sub_i641(flipped, 1, 'checked_wide_int_maxsize_derived_fit.py:20', 'subtraction')).str() + ' ' + (py2v_integer_add_i641(+low, hi, 'checked_wide_int_maxsize_derived_fit.py:20', 'addition')).str())
	println((py2v_integer_sub_i641(lo, 1, 'checked_wide_int_maxsize_derived_fit.py:21', 'subtraction')).str() + ' ' + (py2v_integer_add_i641(py2v_integer_sub_i641(hi, 1, 'checked_wide_int_maxsize_derived_fit.py:21', 'subtraction'), 1, 'checked_wide_int_maxsize_derived_fit.py:21', 'addition')).str() + ' ' + (py2v_integer_add_i641(lo, hi, 'checked_wide_int_maxsize_derived_fit.py:21', 'addition')).str())
	println((above()).str() + ' ' + (near() + 2).str() + ' ' + (py2v_integer_sub1(below(), 1, 'checked_wide_int_maxsize_derived_fit.py:22', 'subtraction')).str() + ' ' + (py2v_integer_sub1(0, below(), 'checked_wide_int_maxsize_derived_fit.py:22', 'negation')).str())
}
