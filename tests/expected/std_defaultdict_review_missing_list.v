module main

import datatypes

fn main_func() {
	mut d := map[string][]int{}
	println((py2v_defaultdict_map_string_list_int1(mut d, 'new').len).str() + ' ' + (d.len).str())
	d['a'] << 1
	d['a'] << 2
	println((d.len).str() + ' ' + (py2v_defaultdict_map_string_list_int1(mut d, 'a')).str())
	mut words := map[string][]string{}
	words['w'] << 'v'
	println((py2v_defaultdict_map_string_list_string1(mut words, 'none').len).str() + ' ' + (words.len).str() + ' ' + (py2v_defaultdict_map_string_list_string1(mut words, 'w')).str())
}

fn py2v_defaultdict_map_string_list_int1(mut values map[string][]int, key string) []int {
	if key !in values {
		values[key] = []int{}
	}
	return values[key] or { []int{} }
}

fn py2v_defaultdict_map_string_list_string1(mut values map[string][]string, key string) []string {
	if key !in values {
		values[key] = []string{}
	}
	return values[key] or { []string{} }
}

fn main() {
	main_func()
}
