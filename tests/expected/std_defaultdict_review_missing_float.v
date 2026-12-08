module main

import datatypes
import pyrt

fn main_func() {
	mut q := map[string]f64{}
	mut a := map[string]f64{}
	x := pyrt.defaultdict_get_float(mut q, 'new')
	y := pyrt.defaultdict_get_float(mut a, 'new')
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

fn main() {
	main_func()
}
