module main

import os

fn main() {
	mut seen := 0
	for _ in int(0) .. int(2) {
		println(seen + 1)
		seen = i64(9223372036854775807)
	}
}

const py2v_unsupported_wide_integer_guard1 = py2v_unsupported_wide_integer('an i64 value leaves checked arithmetic')
