module main

import datatypes
import pyrt

type Any = pyrt.Value

pub struct Box {
pub mut:
	value          Any
	py2v_identity1 []u8 = [u8(0)]
}

pub fn (a Box) py2v_equal1(b Box) bool {
	return a.py2v_identity1.data == b.py2v_identity1.data
}

pub fn (a Box) == (b Box) bool {
	return a.py2v_equal1(b)
}

fn (mut self Box) init() {
	self.value = 0
}

pub fn py2v_new_box() Box {
	mut py2v_instance := Box{}
	py2v_instance.init()
	return py2v_instance
}

fn main() {
	d := map[string]Box{}
	a := d['a']
	b := d['b']
	println(if a == b { 'True' } else { 'False' })
}
