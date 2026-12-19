module main

import pyrt

fn main_func() {
	a := pyrt.list_ref[int]([1])
	mut b := a
	c := pyrt.list_ref[int]([1])
	println([
		(if a.pyrt_identity() == b.pyrt_identity() { 'True' } else { 'False' }).str(),
		(if a.pyrt_identity() == c.pyrt_identity() { 'True' } else { 'False' }).str(),
		(if a.items == c.items { 'True' } else { 'False' }).str(),
	].join(' '))
	b.items << 2
	println('${a.items.str()} ${c.items.str()}')
	x := pyrt.list_ref[&pyrt.ListRef[int]]([a])
	y := [[1, 2]]
	println(if pyrt.eq(pyrt.box(x), pyrt.box(y)) { 'True' } else { 'False' })
}

fn main() {
	main_func()
}
