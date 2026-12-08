module main

import datatypes
import pyrt

fn main_func() {
	mut q := map[string]int{}
	println(pyrt.defaultdict_repr('int', q))
	x := pyrt.defaultdict_get_int(mut q, 'new')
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
	seen := pyrt.defaultdict_get_bool(mut b, 'f')
	println((pyrt.defaultdict_repr('bool', b)).str() + ' ' + (if seen { 'True' } else { 'False' }).str())
	mut n := map[string][]int{}
	n['a'] << 1
	m := pyrt.defaultdict_get_int_list(mut n, 'empty').len
	println((pyrt.defaultdict_repr('list', n)).str() + ' ' + m.str())
	mut w := map[string][]string{}
	w['k'] << "it's"
	text := pyrt.defaultdict_repr('list', w)
	println(text)
}

fn main() {
	main_func()
}
