module main

import datatypes

fn main_func() {
	mut q := map[string]bool{}
	mut a := map[string]bool{}
	x := py2v_defaultdict_map_string_bool1(mut q, 'new')
	y := py2v_defaultdict_map_string_bool1(mut a, 'new')
	println('${q.len} ${a.len}')
	println((if x == false { 'True' } else { 'False' }).str() + ' ' + (if y == false {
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

fn py2v_defaultdict_map_string_bool1(mut values map[string]bool, key string) bool {
	if key !in values {
		values[key] = false
	}
	return values[key] or { false }
}

fn main() {
	main_func()
}
