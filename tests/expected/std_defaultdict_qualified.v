module main

import datatypes

fn main_func() {
	mut d := map[string]int{}
	for w in ['a', 'b', 'a'] {
		d[w] = py2v_integer_add1(d[w], 1, 'std_defaultdict_qualified.py:7', 'addition')
	}
	println((py2v_defaultdict_map_string_int1(mut d, 'a')).str() + ' ' + (py2v_defaultdict_map_string_int1(mut d, 'b')).str())
	mut g := map[string][]int{}
	g['x'] << 1
	g['x'] << 2
	println(py2v_defaultdict_map_string_list_int1(mut g, 'x'))
	for k, n in d {
		println('${k} ${n}')
	}
	println((py2v_defaultdict_map_string_int1(mut d, 'q')).str() + ' ' + (py2v_defaultdict_map_string_list_int1(mut g, 'y')).str())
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

fn py2v_defaultdict_map_string_int1(mut values map[string]int, key string) int {
	if key !in values {
		values[key] = 0
	}
	return values[key] or { 0 }
}

fn py2v_defaultdict_map_string_list_int1(mut values map[string][]int, key string) []int {
	if key !in values {
		values[key] = []int{}
	}
	return values[key] or { []int{} }
}

fn main() {
	main_func()
}
