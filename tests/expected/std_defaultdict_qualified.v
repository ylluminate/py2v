module main

import datatypes
import pyrt

fn main_func() {
	mut d := map[string]int{}
	for w in ['a', 'b', 'a'] {
		d[w] = py2v_integer_add1(d[w], 1, 'std_defaultdict_qualified.py:7', 'addition')
	}
	println((pyrt.defaultdict_get_int(mut d, 'a')).str() + ' ' + (pyrt.defaultdict_get_int(mut d, 'b')).str())
	mut g := map[string][]int{}
	g['x'] << 1
	g['x'] << 2
	println(pyrt.defaultdict_get_int_list(mut g, 'x'))
	for k, n in d {
		println('${k} ${n}')
	}
	println((pyrt.defaultdict_get_int(mut d, 'q')).str() + ' ' + (pyrt.defaultdict_get_int_list(mut g, 'y')).str())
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

fn main() {
	main_func()
}
