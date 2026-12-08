module main

import datatypes
import pyrt

fn main_func() {
	mut q := map[string]string{}
	mut a := map[string]string{}
	x := pyrt.defaultdict_get_string(mut q, 'new')
	y := pyrt.defaultdict_get_string(mut a, 'new')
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

fn main() {
	main_func()
}
