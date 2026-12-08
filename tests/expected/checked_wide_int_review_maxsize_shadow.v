module main

import os

fn local(s int) int {
	return s + 1
}

fn inner() int {
	s := 7
	return py2v_integer_mul1(s, 2, 'checked_wide_int_review_maxsize_shadow.py:10', 'multiplication')
}

@[noreturn]
fn py2v_integer_overflow1(site string, operation string) {
	flush_stdout()
	eprintln('py2v_integer_overflow: ${site}: ${operation} exceeds the V int range')
	exit(1)
}

@[inline]
fn py2v_integer_mul1(a int, b int, site string, operation string) int {
	max := int(9223372036854775807)
	min := -max - 1
	if (a > 0 && ((b > 0 && a > max / b) || b < min / a)) || (a < 0 && ((b > 0 && a < min / b) || (b < 0 && a < max / b))) {
		py2v_integer_overflow1(site, operation)
	}
	return a * b
}

fn main() {
	println('${local(4)} ${inner()}')
	println(i64(9223372036854775807))
}
