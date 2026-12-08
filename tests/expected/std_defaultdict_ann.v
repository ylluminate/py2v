module main

import datatypes
import pyrt

fn main_func() {
	mut count := map[string]int{}
	for w in ['a', 'b', 'a', 'c', 'a'] {
		count[w] = py2v_integer_add1(count[w], 1, 'std_defaultdict_ann.py:7', 'addition')
	}
	println((pyrt.defaultdict_get_int(mut count, 'a')).str() + ' ' + (count.len).str())
	mut groups := map[string][]int{}
	for i, k in ['x', 'y', 'x'] {
		groups[k] << i
	}
	println((pyrt.defaultdict_get_int_list(mut groups, 'x')).str() + ' ' + (pyrt.defaultdict_get_int_list(mut groups, 'y')).str())
	mut names := map[string]string{}
	names['k'] += 'v'
	println((pyrt.defaultdict_get_string(mut names, 'k')).str() + ' ' + (if pyrt.defaultdict_get_string(mut names, 'missing') == '' {
		'True'
	} else {
		'False'
	}).str())
	for k, n in count {
		println('${k} ${n}')
	}
	println(pyrt.defaultdict_get_int(mut count, 'zz'))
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
