module main

import os

fn main() {
	dist := [i64(9223372036854775807)].repeat(2)
	ordered := dist.clone()
	println(ordered[0] + 1)
}

const py2v_unsupported_wide_integer_guard1 = py2v_unsupported_wide_integer('an i64 value leaves checked arithmetic')
