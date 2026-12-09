module main

import datatypes
import math

fn main_func() {
	mut d := map[string]int{}
	keys := ['p', 'q']
	println('${keys.map(py2v_defaultdict_map_string_int1(mut d, it))} ${d.len}')
	println((py2v_integer_inferred_sum1(['r', 'p'].map(py2v_defaultdict_map_string_int1(mut d, it)), 0, 'std_defaultdict_use_nested.py:8')).str() + ' ' + (d.len).str())
	println((py2v_defaultdict_map_string_int1(mut d, 's') + 5).str() + ' ' + ((py2v_defaultdict_map_string_int1(mut d, 't')).str() + '!').str() + ' ' + (d.len).str())
	if py2v_defaultdict_map_string_int1(mut d, 'u') == 0 && d.len > 2 {
		println('inserted ${d.len}')
	}
	mut i := 0
	for py2v_defaultdict_map_string_int1(mut d, 'w' + i.str()) == 0 && i < 2 {
		i = py2v_integer_add1(i, 1, 'std_defaultdict_use_nested.py:14', 'addition')
	}
	println('${d.len} ${py2v_defaultdict_map_string_int1(mut d, 'v')} ${d.len}')
	d['a'] = py2v_defaultdict_map_string_int1(mut d, 'b') + 1
	println((d.len).str() + ' ' + (py2v_defaultdict_map_string_int1(mut d, 'a')).str() + ' ' + (if ('z' in d) {
		'True'
	} else {
		'False'
	}).str())
	mut n := map[int]int{}
	n[3] += 1
	println('${py2v_defaultdict_map_int_int1(mut n, 3)} ${py2v_defaultdict_map_int_int1(mut n, 4)} ${n.len}')
}

fn py2v_defaultdict_map_string_int1(mut values map[string]int, key string) int {
	if key !in values {
		values[key] = 0
	}
	return values[key] or { 0 }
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

fn py2v_integer_sum1[T](items []T, start int, site string) int {
	$if (T is $int && T !is u64) || T is bool {
		mut total := start
		for item in items { total = py2v_integer_add1(total, int(item), site, 'sum') }
		return total
	} $else {
		$compile_error('py2v_unsupported_integer_sum: expected native integer elements')
	}
}

fn py2v_integer_inferred_sum1[T](items []T, start int, site string) T {
	$if T is u64 {
		$compile_error('py2v_unsupported_wide_integer: sum may exceed u64')
	} $else $if T is $int {
		value := py2v_integer_sum1(items, start, site)
		if value < int(math.minof[T]()) || value > int(math.maxof[T]()) {
			py2v_integer_overflow1(site, 'integer narrowing')
		}
		return T(value)
	} $else $if T is $float {
		$compile_error('py2v_unsupported_unproven_float_sum: Python element types are not proven')
	} $else {
		$compile_error('py2v_unsupported_integer_sum: expected native integer elements')
	}
}

fn py2v_defaultdict_map_int_int1(mut values map[int]int, key int) int {
	if key !in values {
		values[key] = 0
	}
	return values[key] or { 0 }
}

fn main() {
	main_func()
}
