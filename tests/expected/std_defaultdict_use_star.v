module main

import datatypes
import pyrt

fn main_func() {
	mut d := map[string]int{}
	println((d.len).str() + ' ' + (pyrt.defaultdict_repr('int', d)).str())
}

fn main() {
	main_func()
}
