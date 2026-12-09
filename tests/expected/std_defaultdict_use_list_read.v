module main

import datatypes
import pyrt

fn main_func() {
	mut g := map[string][]int{}
	g['x'] << [3, 1]
	g['x'] << []int{len: 3, init: index}.map(py2v_integer_mul1(it, 2, 'std_defaultdict_use_list_read.py:7', 'multiplication'))
	py2v_defaultdict_map_string_list_int1(mut g, 'new')
	println(g.len)
	println(py2v_defaultdict_map_string_list_int1(mut g, 'x').sorted())
	println(py2v_integer_sum1(py2v_defaultdict_map_string_list_int1(mut g, 'x'), 0, 'std_defaultdict_use_list_read.py:11'))
	println((py2v_defaultdict_map_string_list_int1(mut g, 'x')[py2v_defaultdict_map_string_list_int1(mut g, 'x').len - 1]).str() + ' ' + (if (3 in py2v_defaultdict_map_string_list_int1(mut g, 'x')) {
		'True'
	} else {
		'False'
	}).str())
	for i, v_ in py2v_defaultdict_map_string_list_int1(mut g, 'x') {
		println('${i} ${v_}')
	}
	py2v_defaultdict_map_string_list_int1(mut g, 'x')[0] = 8
	println(py2v_defaultdict_map_string_list_int1(mut g, 'x'))
	println(pyrt.defaultdict_repr('list', g))
}

@[noreturn]
fn py2v_integer_overflow1(site string, operation string) {
	flush_stdout()
	eprintln('py2v_integer_overflow: ${site}: ${operation} exceeds the V int range')
	exit(1)
}

@[inline]
fn py2v_integer_mul1(a int, b int, site string, operation string) int {
	max := int(9223372036854775807)
	min := -max - 1
	if (a > 0 && ((b > 0 && a > max / b) || b < min / a)) || (a < 0 && ((b > 0 && a < min / b) || (b < 0 && a < max / b))) {
		py2v_integer_overflow1(site, operation)
	}
	return a * b
}

fn py2v_defaultdict_map_string_list_int1(mut values map[string][]int, key string) []int {
	if key !in values {
		values[key] = []int{}
	}
	return values[key] or { []int{} }
}

@[inline]
fn py2v_integer_add1(a int, b int, site string, operation string) int {
	max := int(9223372036854775807)
	min := -max - 1
	if (b > 0 && a > max - b) || (b < 0 && a < min - b) { py2v_integer_overflow1(site, operation) }
	return a + b
}

fn py2v_integer_sum1[T](items []T, start int, site string) int {
	$if (T is $int && T !is u64) || T is bool {
		mut total := start
		for item in items { total = py2v_integer_add1(total, int(item), site, 'sum') }
		return total
	} $else {
		$compile_error('py2v_unsupported_integer_sum: expected native integer elements')
	}
}

fn main() {
	main_func()
}
