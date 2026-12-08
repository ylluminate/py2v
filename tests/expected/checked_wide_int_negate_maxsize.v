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

fn main() {
	lowest := py2v_integer_sub_i641(py2v_integer_sub_i641(0, i64(9223372036854775807), 'checked_wide_int_negate_maxsize.py:3', 'negation'), 1, 'checked_wide_int_negate_maxsize.py:3', 'subtraction')
	highest := i64(9223372036854775807)
	println(highest.str() + ' ' + lowest.str() + ' ' + (py2v_integer_sub_i641(0, highest, 'checked_wide_int_negate_maxsize.py:5', 'negation')).str())
	println((py2v_integer_sub_i641(i64(9223372036854775807), 1, 'checked_wide_int_negate_maxsize.py:6', 'subtraction')).str() + ' ' + (py2v_integer_sub_i641(0, i64(9223372036854775807), 'checked_wide_int_negate_maxsize.py:6', 'negation')).str() + ' ' + (+highest).str())
	println((py2v_integer_add_i641(lowest, highest, 'checked_wide_int_negate_maxsize.py:7', 'addition')).str() + ' ' + (py2v_integer_add_i641(py2v_integer_sub_i641(highest, 1, 'checked_wide_int_negate_maxsize.py:7', 'subtraction'), 1, 'checked_wide_int_negate_maxsize.py:7', 'addition')).str())
	big := i64(9223372036854775807)
	println((py2v_integer_sub_i641(0, big, 'checked_wide_int_negate_maxsize.py:9', 'negation')).str() + ' ' + (py2v_integer_sub_i641(py2v_integer_sub_i641(0, big, 'checked_wide_int_negate_maxsize.py:9', 'negation'), 1, 'checked_wide_int_negate_maxsize.py:9', 'subtraction')).str() + ' ' + (py2v_integer_sub_i641(0, py2v_integer_sub_i641(0, big, 'checked_wide_int_negate_maxsize.py:9', 'negation'), 'checked_wide_int_negate_maxsize.py:9', 'negation')).str())
}
