module main

import datatypes
import pyrt

fn main_func() {
	mut d := map[string]int{}
	d['a'] = 1
	d['b'] += 2
	x := py2v_defaultdict_map_string_int1(mut d, 'c')
	d.delete('a')
	println((pyrt.defaultdict_repr('int', d)).str() + ' ' + (d.len).str() + ' ' + x.str())
	mut q := map[string]string{}
	q['k'] += 'v'
	q.delete('k')
	println((pyrt.defaultdict_repr('str', q)).str() + ' ' + (q.len).str())
	println((if py2v_defaultdict_map_string_string1(mut q, 'k') == '' { 'True' } else { 'False' }).str() + ' ' + (q.len).str())
	mut g := map[string][]int{}
	g['x'] << 1
	g.delete('x')
	println(pyrt.defaultdict_repr('list', g))
}

fn py2v_defaultdict_map_string_int1(mut values map[string]int, key string) int {
	if key !in values {
		values[key] = 0
	}
	return values[key] or { 0 }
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
