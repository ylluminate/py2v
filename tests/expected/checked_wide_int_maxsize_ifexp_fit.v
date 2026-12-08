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
	n := 3
	far := if n > 0 { i64(9223372036854775807) } else { 0 }
	near := if n > 0 { 0 } else { i64(9223372036854775807) }
	low := py2v_integer_sub_i641(py2v_integer_sub_i641(0, i64(9223372036854775807), 'checked_wide_int_maxsize_ifexp_fit.py:6', 'negation'), 1, 'checked_wide_int_maxsize_ifexp_fit.py:6', 'subtraction')
	println((py2v_integer_sub_i641(far, 1, 'checked_wide_int_maxsize_ifexp_fit.py:7', 'subtraction')).str() + ' ' + (py2v_integer_add_i641(near, 1, 'checked_wide_int_maxsize_ifexp_fit.py:7', 'addition')).str() + ' ' + (py2v_integer_add_i641(if n > 0 {
		low
	} else {
		0
	}, 1, 'checked_wide_int_maxsize_ifexp_fit.py:7', 'addition')).str())
	println((if far == i64(9223372036854775807) { -1 } else { far }).str() + ' ' + (py2v_integer_add_i641(if n < 0 {
		far
	} else {
		n
	}, 1, 'checked_wide_int_maxsize_ifexp_fit.py:8', 'addition')).str())
}
