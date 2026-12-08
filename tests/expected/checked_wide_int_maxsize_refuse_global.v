@[has_globals]
module main

import os

fn reach() {
	// global far: prefer mut parameter or struct field over __global
	far := i64(9223372036854775807)
}

fn main() {
	far := 0
	reach()
	println(far + 1)
}

const py2v_unsupported_wide_integer_guard1 = py2v_unsupported_wide_integer('an i64 value leaves checked arithmetic')
