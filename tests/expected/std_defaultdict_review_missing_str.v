module main

import datatypes

fn main_func() {
	mut q := map[string]string{}
	mut a := map[string]string{}
	x := py2v_defaultdict_map_string_string1(mut q, 'new')
	y := py2v_defaultdict_map_string_string1(mut a, 'new')
	println('${q.len} ${a.len}')
	println((if x == '' { 'True' } else { 'False' }).str() + ' ' + (if y == '' {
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

fn py2v_defaultdict_map_string_string1(mut values map[string]string, key string) string {
	if key !in values {
		values[key] = ''
	}
	return values[key] or { '' }
}

fn main() {
	main_func()
}
