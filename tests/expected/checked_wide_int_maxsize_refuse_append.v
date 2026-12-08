module main

import os

fn main() {
	mut near := [3]
	near << i64(9223372036854775807)
	println(near[1] + 1)
}

const py2v_unsupported_wide_integer_guard1 = py2v_unsupported_wide_integer('an i64 value leaves checked arithmetic')
