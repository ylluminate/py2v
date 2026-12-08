module main

import os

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
			if graph[u][v_] > 0 && !seen[v_] && py2v_integer_add_i641(dist[u], graph[u][v_], 'checked_wide_int_maxsize_repeat_cross.py:16', 'addition') < dist[v_] {
				dist[v_] = py2v_integer_add_i641(dist[u], graph[u][v_], 'checked_wide_int_maxsize_repeat_cross.py:17', 'addition')
			}
		}
	}
	println(dist)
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
	shortest([[0, 4, 0, 0], [4, 0, 0, 0], [0, 0, 0, 7], [0, 0, 7, 0]], 0)
}
