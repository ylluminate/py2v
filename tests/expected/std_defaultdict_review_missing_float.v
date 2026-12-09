module main

import datatypes

fn main_func() {
	mut q := map[string]f64{}
	mut a := map[string]f64{}
	x := py2v_defaultdict_map_string_f641(mut q, 'new')
	y := py2v_defaultdict_map_string_f641(mut a, 'new')
	println('${q.len} ${a.len}')
	println((if x == 0.0 { 'True' } else { 'False' }).str() + ' ' + (if y == 0.0 {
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

fn py2v_defaultdict_map_string_f641(mut values map[string]f64, key string) f64 {
	if key !in values {
		values[key] = 0.0
	}
	return values[key] or { 0.0 }
}

fn main() {
	main_func()
}
