module main

import rand
import pyrt

fn check() {
	mut values := pyrt.list_ref[int]((rand.choose([]int{len: 8, init: index}, 2) or { panic(err) }))
	mut alias := values
	alias.items << 10
	values.items << 11
	println(if values.pyrt_identity() == alias.pyrt_identity() { 'True' } else { 'False' })
	println(values.items.len)
	println(values.items[values.items.len - 2])
	println(alias.items[alias.items.len - 1])
}

fn main() {
	check()
}
