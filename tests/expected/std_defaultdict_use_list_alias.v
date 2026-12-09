module main

import datatypes
import pyrt

fn main_func() {
	mut d := map[string]&pyrt.ListRef[int]{}
	mut x := py2v_defaultdict_map_string_ref_pyrt_listref_int1(mut d, 'new')
	println('${d.len} ${x.items.len}')
	x.items << 1
	py2v_defaultdict_map_string_ref_pyrt_listref_int1(mut d, 'new').items << 2
	println((pyrt.str(pyrt.box(py2v_defaultdict_map_string_ref_pyrt_listref_int1(mut d, 'new')))).str() + ' ' + (pyrt.str(pyrt.box(x))).str() + ' ' + (d.len).str())
	py2v_defaultdict_map_string_ref_pyrt_listref_int1(mut d, 'other').items << 3
	mut y := py2v_defaultdict_map_string_ref_pyrt_listref_int1(mut d, 'other')
	y.items << 4
	println(pyrt.defaultdict_repr('list', d))
	mut words := map[string]&pyrt.ListRef[string]{}
	mut w := py2v_defaultdict_map_string_ref_pyrt_listref_string1(mut words, 'k')
	w.items << 'a'
	println((pyrt.defaultdict_repr('list', words)).str() + ' ' + (pyrt.str(pyrt.box(w))).str())
}

fn py2v_defaultdict_map_string_ref_pyrt_listref_int1(mut values map[string]&pyrt.ListRef[int], key string) &pyrt.ListRef[int] {
	if key !in values {
		values[key] = pyrt.list_ref[int]([]int{})
	}
	return values[key] or { pyrt.list_ref[int]([]int{}) }
}

fn py2v_defaultdict_map_string_ref_pyrt_listref_string1(mut values map[string]&pyrt.ListRef[string], key string) &pyrt.ListRef[string] {
	if key !in values {
		values[key] = pyrt.list_ref[string]([]string{})
	}
	return values[key] or { pyrt.list_ref[string]([]string{}) }
}

fn main() {
	main_func()
}
