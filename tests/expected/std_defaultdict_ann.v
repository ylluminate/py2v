module main

import datatypes

fn main_func() {
	mut count := map[string]int{}
	for w in ['a', 'b', 'a', 'c', 'a'] {
		count[w] = py2v_integer_add1(count[w], 1, 'std_defaultdict_ann.py:7', 'addition')
	}
	println((py2v_defaultdict_map_string_int1(mut count, 'a')).str() + ' ' + (count.len).str())
	mut groups := map[string][]int{}
	for i, k in ['x', 'y', 'x'] {
		groups[k] << i
	}
	println((py2v_defaultdict_map_string_list_int1(mut groups, 'x')).str() + ' ' + (py2v_defaultdict_map_string_list_int1(mut groups, 'y')).str())
	mut names := map[string]string{}
	names['k'] += 'v'
	println((py2v_defaultdict_map_string_string1(mut names, 'k')).str() + ' ' + (if py2v_defaultdict_map_string_string1(mut names, 'missing') == '' {
		'True'
	} else {
		'False'
	}).str())
	for k, n in count {
		println('${k} ${n}')
	}
	println(py2v_defaultdict_map_string_int1(mut count, 'zz'))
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

fn py2v_defaultdict_map_string_string1(mut values map[string]string, key string) string {
	if key !in values {
		values[key] = ''
	}
	return values[key] or { '' }
}

fn main() {
	main_func()
}
