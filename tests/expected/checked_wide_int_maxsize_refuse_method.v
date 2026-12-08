module main

import os
import math

pub struct Best {
}

fn (self Best) lowest(numbers []int) int {
	mut best := i64(9223372036854775807)
	for x in numbers {
		best = math.min(best, x)
	}
	return best
}

fn main() {
	println(Best{}.lowest([]) + 1)
}

const py2v_unsupported_wide_integer_guard1 = py2v_unsupported_wide_integer('an i64 value leaves checked arithmetic')
