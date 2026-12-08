module main

import os
import arrays

fn fewest(coins []int, amount int) {
	mut need := [i64(9223372036854775807)].repeat(amount + 1)
	need[0] = 0
	py2v_range_stop1 := int(amount + 1)
	for i in int(1) .. py2v_range_stop1 {
		for c in coins {
			if c <= i {
				need[i] = arrays.min([need[i],
					py2v_integer_add_i641(need[i - c], 1, 'checked_wide_int_maxsize_minmax_cross.py:10', 'addition')]) or { panic('!') }
			}
		}
	}
	println(need[amount])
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
	fewest([1, 2, 5], 11)
	fewest([2], 3)
}
