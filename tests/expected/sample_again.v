module main

import rand
import pyrt

fn check() {
	deck := (rand.choose([]int{len: 4, init: index}, 3) or { panic(err) })
	mut picked := pyrt.list_ref[int]((rand.choose(deck, 2) or { panic(err) }))
	mut other := picked
	other.items << 33
	picked.items << 44
	println(if picked.pyrt_identity() == other.pyrt_identity() { 'True' } else { 'False' })
	println(other.items.len)
	println(other.items[other.items.len - 1])
	println(deck.len)
}

fn main() {
	check()
}
