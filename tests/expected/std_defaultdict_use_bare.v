module main

import datatypes
import pyrt

fn main_func() {
	mut d := map[string]int{}
	println(pyrt.defaultdict_repr('int', d))
	x := py2v_defaultdict_map_string_int1(mut d, 'new')
	d['a'] += 2
	println((pyrt.defaultdict_repr('int', d)).str() + ' ' + x.str() + ' ' + (d.len).str())
	mut s := map[string]string{}
	s['k'] += 'v'
	println(pyrt.defaultdict_repr('str', s))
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
