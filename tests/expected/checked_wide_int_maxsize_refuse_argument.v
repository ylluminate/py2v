module main

import os

fn bump(x int) int {
	return x + 1
}

fn main() {
	println(bump(i64(9223372036854775807)))
}

const py2v_unsupported_wide_integer_guard1 = py2v_unsupported_wide_integer('an i64 value leaves checked arithmetic')
