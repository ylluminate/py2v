module main

import datatypes

fn main_func() {
	mut q := map[string]int{}
	mut a := map[string]int{}
	x := py2v_defaultdict_map_string_int1(mut q, 'new')
	y := py2v_defaultdict_map_string_int1(mut a, 'new')
	println('${q.len} ${a.len}')
	println((if x == 0 { 'True' } else { 'False' }).str() + ' ' + (if y == 0 {
		'True'
	} else {
		'False'
	}).str())
	println((if ('new' in q) { 'True' } else { 'False' }).str() + ' ' + (if ('other' in a) {
		'True'
	} else {
		'False'
	}).str())
}

fn py2v_defaultdict_map_string_int1(mut values map[string]int, key string) int {
	if key !in values {
		values[key] = 0
	}
	return values[key] or { 0 }
}

fn main() {
	main_func()
}
