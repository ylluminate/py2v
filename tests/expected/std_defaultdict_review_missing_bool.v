module main

import datatypes
import pyrt

fn main_func() {
	mut q := map[string]bool{}
	mut a := map[string]bool{}
	x := pyrt.defaultdict_get_bool(mut q, 'new')
	y := pyrt.defaultdict_get_bool(mut a, 'new')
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

fn main() {
	main_func()
}
