module main

import os
import arrays

fn shortest(graph [][]int, src int) {
	n := graph.len
	mut dist := [i64(9223372036854775807)].repeat(n)
	dist[src] = 0
	mut seen := [false].repeat(n)
	py2v_range_stop1 := int(n)
	for _ in int(0) .. py2v_range_stop1 {
		mut u := -1
		py2v_range_stop2 := int(n)
		for i in int(0) .. py2v_range_stop2 {
			if !seen[i] && (u == -1 || dist[i] < dist[u]) {
				u = i
			}
		}
		seen[u] = true
		py2v_range_stop3 := int(n)
		for v_ in int(0) .. py2v_range_stop3 {
			if graph[u][v_] > 0 && !seen[v_] && dist[u] != i64(9223372036854775807) && py2v_integer_add_i641(dist[u], graph[u][v_], 'checked_wide_int_maxsize_repeat_fit.py:17', 'addition') < dist[v_] {
				dist[v_] = py2v_integer_add_i641(dist[u], graph[u][v_], 'checked_wide_int_maxsize_repeat_fit.py:18', 'addition')
			}
		}
	}
	println(dist)
	for i, d in dist {
		println(i.str() + ' ' + (py2v_integer_sub_i641(d, 1, 'checked_wide_int_maxsize_repeat_fit.py:21', 'subtraction')).str())
	}
	for d in dist {
		println('${py2v_integer_sub_i641(d, 2, 'checked_wide_int_maxsize_repeat_fit.py:23', 'subtraction')}')
	}
	println((dist.len).str() + ' ' + (arrays.min(dist) or { panic('!') }).str() + ' ' + (py2v_integer_sub_i641(arrays.max(dist) or { panic('!') }, 1, 'checked_wide_int_maxsize_repeat_fit.py:24', 'subtraction')).str())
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

@[inline]
fn py2v_integer_sub_i641(a i64, b i64, site string, operation string) i64 {
	max := i64(9223372036854775807)
	min := -max - 1
	if (b > 0 && a < min + b) || (b < 0 && a > max + b) { py2v_integer_overflow1(site, operation) }
	return a - b
}

fn main() {
	shortest([[0, 4, 0, 0], [4, 0, 0, 0], [0, 0, 0, 7], [0, 0, 7, 0]], 0)
	mut low := [
		py2v_integer_sub_i641(py2v_integer_sub_i641(0, i64(9223372036854775807), 'checked_wide_int_maxsize_repeat_fit.py:28', 'negation'), 1, 'checked_wide_int_maxsize_repeat_fit.py:28', 'subtraction'),
	].repeat(2)
	low[1] = py2v_integer_add_i641(low[1], 5, 'checked_wide_int_maxsize_repeat_fit.py:29', 'addition')
	println((py2v_integer_add_i641(low[0], 1, 'checked_wide_int_maxsize_repeat_fit.py:30', 'addition')).str() + ' ' + (low[1]).str() + ' ' + (py2v_integer_sub_i641(low[1..][0], 5, 'checked_wide_int_maxsize_repeat_fit.py:30', 'subtraction')).str())
}
