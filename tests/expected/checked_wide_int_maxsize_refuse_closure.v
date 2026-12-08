module main

import os

fn outer() int {
	far := i64(9223372036854775807)
	py2v_capture1 := &far
	inner := fn [py2v_capture1] () int {
		return py2v_integer_add_i641((*py2v_capture1), 1, 'checked_wide_int_maxsize_refuse_closure.py:8', 'addition')
	}
	return inner()
}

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

fn main() {
	println(outer())
}

const py2v_unsupported_wide_integer_guard1 = py2v_unsupported_wide_integer('an i64 value leaves checked arithmetic')
