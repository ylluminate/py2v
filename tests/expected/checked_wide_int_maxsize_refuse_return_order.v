module main

import os
import math

fn above() int {
	return lowest([]) + 1
}

fn lowest(numbers []int) int {
	mut best := i64(9223372036854775807)
	for x in numbers {
		best = math.min(best, x)
	}
	return best
}

fn main() {
	println(above())
}

const py2v_unsupported_wide_integer_guard1 = py2v_unsupported_wide_integer('an i64 value leaves checked arithmetic')
