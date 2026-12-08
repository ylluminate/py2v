module main

import os

fn main() {
	n := 3
	ends := [n, i64(9223372036854775807)]
	println(ends[1] + 1)
}

const py2v_unsupported_wide_integer_guard1 = py2v_unsupported_wide_integer('an i64 value leaves checked arithmetic')
