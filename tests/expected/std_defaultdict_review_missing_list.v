module main

import datatypes
import pyrt

fn main_func() {
	mut d := map[string][]int{}
	println((pyrt.defaultdict_get_int_list(mut d, 'new').len).str() + ' ' + (d.len).str())
	d['a'] << 1
	d['a'] << 2
	println((d.len).str() + ' ' + (pyrt.defaultdict_get_int_list(mut d, 'a')).str())
	mut words := map[string][]string{}
	words['w'] << 'v'
	println((pyrt.defaultdict_get_string_list(mut words, 'none').len).str() + ' ' + (words.len).str() + ' ' + (pyrt.defaultdict_get_string_list(mut words, 'w')).str())
}

fn main() {
	main_func()
}
