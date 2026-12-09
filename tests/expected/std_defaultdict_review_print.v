module main

import datatypes
import pyrt

fn main_func() {
	mut q := map[string]int{}
	println(pyrt.defaultdict_repr('int', q))
	x := py2v_defaultdict_map_string_int1(mut q, 'new')
	q['x'] += 2
	println(pyrt.defaultdict_repr('int', q))
	println(x.str() + ' ' + (pyrt.defaultdict_repr('int', q)).str() + ' ' + ('end').str())
	println(pyrt.defaultdict_repr('int', q))
	println(pyrt.defaultdict_repr('int', q))
	println('v=${pyrt.defaultdict_repr('int', q)}')
	println('${pyrt.defaultdict_repr('int', q)} ${pyrt.defaultdict_repr('int', q)}')
	mut s := map[string]string{}
	s["it's"] = 'a\nb'
	s['say \"hi\"'] = ''
	println(pyrt.defaultdict_repr('str', s))
	mut f := map[string]f64{}
	f['a'] += 2.0
	f['b'] = 1e+20
	println(pyrt.defaultdict_repr('float', f))
	mut b := map[string]bool{}
	b['t'] = true
	seen := py2v_defaultdict_map_string_bool1(mut b, 'f')
	println((pyrt.defaultdict_repr('bool', b)).str() + ' ' + (if seen { 'True' } else { 'False' }).str())
	mut n := map[string][]int{}
	n['a'] << 1
	m := py2v_defaultdict_map_string_list_int1(mut n, 'empty').len
	println((pyrt.defaultdict_repr('list', n)).str() + ' ' + m.str())
	mut w := map[string][]string{}
	w['k'] << "it's"
	text := pyrt.defaultdict_repr('list', w)
	println(text)
}

fn py2v_defaultdict_map_string_int1(mut values map[string]int, key string) int {
	if key !in values {
		values[key] = 0
	}
	return values[key] or { 0 }
}

fn py2v_defaultdict_map_string_bool1(mut values map[string]bool, key string) bool {
	if key !in values {
		values[key] = false
	}
	return values[key] or { false }
}

fn py2v_defaultdict_map_string_list_int1(mut values map[string][]int, key string) []int {
	if key !in values {
		values[key] = []int{}
	}
	return values[key] or { []int{} }
}

fn main() {
	main_func()
}
