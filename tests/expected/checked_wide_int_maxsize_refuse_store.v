module main

import os

fn main() {
	mut cost := [0].repeat(3)
	cost[1] = i64(9223372036854775807)
	println(cost[1] + 1)
}

const py2v_unsupported_wide_integer_guard1 = py2v_unsupported_wide_integer('an i64 value leaves checked arithmetic')
