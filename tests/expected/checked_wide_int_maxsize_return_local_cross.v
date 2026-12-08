module main

import os
import math

fn lowest(numbers []int) int {
	mut best := i64(9223372036854775807)
	for x in numbers {
		best = math.min(best, x)
	}
	return best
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
	println(py2v_integer_add_i641(lowest([]), 1, 'checked_wide_int_maxsize_return_local_cross.py:11', 'addition'))
}
