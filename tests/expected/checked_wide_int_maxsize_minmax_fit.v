module main

import os
import arrays
import math

fn shortest_run(target int, numbers []int) {
	mut left := 0
	mut right := 0
	mut total := 0
	mut best := i64(9223372036854775807)
	for right < numbers.len {
		py2v_old1 := total
		py2v_aug_result2 := py2v_integer_add1(py2v_old1, numbers[right], 'checked_wide_int_maxsize_minmax_fit.py:9', 'addition')
		total = py2v_aug_result2
		for total >= target && left <= right {
			best = arrays.min([best, right - left + 1]) or { panic('!') }
			py2v_old3 := total
			py2v_aug_result4 := py2v_old3 - numbers[left]
			total = py2v_aug_result4
			left = py2v_integer_add1(left, 1, 'checked_wide_int_maxsize_minmax_fit.py:13', 'addition')
		}
		right = py2v_integer_add1(right, 1, 'checked_wide_int_maxsize_minmax_fit.py:14', 'addition')
	}
	println(if best == i64(9223372036854775807) { 0 } else { best })
}

fn largest_sum(numbers []int) {
	mut best := py2v_integer_sub_i641(py2v_integer_sub_i641(0, i64(9223372036854775807), 'checked_wide_int_maxsize_minmax_fit.py:19', 'negation'), 1, 'checked_wide_int_maxsize_minmax_fit.py:19', 'subtraction')
	mut current := 0
	for x in numbers {
		current = arrays.max([x,
			py2v_integer_add1(current, x, 'checked_wide_int_maxsize_minmax_fit.py:22', 'addition')]) or { panic('!') }
		best = math.max(best, current)
	}
	println(best.str() + ' ' + (py2v_integer_sub_i641(math.max(best, i64(9223372036854775807)), 1, 'checked_wide_int_maxsize_minmax_fit.py:24', 'subtraction')).str() + ' ' + (py2v_integer_add_i641(arrays.min([
		py2v_integer_sub_i641(0, i64(9223372036854775807), 'checked_wide_int_maxsize_minmax_fit.py:24', 'negation'),
		best,
		5,
	]) or { panic('!') }, 1, 'checked_wide_int_maxsize_minmax_fit.py:24', 'addition')).str())
}

@[noreturn]
fn py2v_integer_overflow1(site string, operation string) {
	flush_stdout()
	eprintln('py2v_integer_overflow: ${site}: ${operation} exceeds the V int range')
	exit(1)
}

@[inline]
fn py2v_integer_add1(a int, b int, site string, operation string) int {
	max := int(9223372036854775807)
	min := -max - 1
	if (b > 0 && a > max - b) || (b < 0 && a < min - b) { py2v_integer_overflow1(site, operation) }
	return a + b
}

@[inline]
fn py2v_integer_sub_i641(a i64, b i64, site string, operation string) i64 {
	max := i64(9223372036854775807)
	min := -max - 1
	if (b > 0 && a < min + b) || (b < 0 && a > max + b) { py2v_integer_overflow1(site, operation) }
	return a - b
}

@[inline]
fn py2v_integer_add_i641(a i64, b i64, site string, operation string) i64 {
	max := i64(9223372036854775807)
	min := -max - 1
	if (b > 0 && a > max - b) || (b < 0 && a < min - b) { py2v_integer_overflow1(site, operation) }
	return a + b
}

fn main() {
	shortest_run(7, [2, 3, 1, 2, 4, 3])
	shortest_run(70, [2, 3, 1, 2, 4, 3])
	largest_sum([-2, 1, -3, 4, -1, 2, 1, -5, 4])
	largest_sum([])
	pair := [
		py2v_integer_sub_i641(py2v_integer_sub_i641(0, i64(9223372036854775807), 'checked_wide_int_maxsize_minmax_fit.py:31', 'negation'), 1, 'checked_wide_int_maxsize_minmax_fit.py:31', 'subtraction'),
		i64(9223372036854775807),
	]
	println((py2v_integer_sub_i641(arrays.max(pair) or { panic('!') }, 1, 'checked_wide_int_maxsize_minmax_fit.py:32', 'subtraction')).str() + ' ' + (py2v_integer_add_i641(arrays.min(pair) or { panic('!') }, 1, 'checked_wide_int_maxsize_minmax_fit.py:32', 'addition')).str())
}
