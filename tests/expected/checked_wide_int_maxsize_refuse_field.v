module main

import os

pub struct Best {
pub mut:
	value int
}

fn (mut self Best) init() {
	self.value = i64(9223372036854775807)
}

pub fn py2v_new_best() Best {
	mut py2v_instance := Best{}
	py2v_instance.init()
	return py2v_instance
}

fn main() {
	b := py2v_new_best()
	println(b.value + 1)
}

const py2v_unsupported_wide_integer_guard1 = py2v_unsupported_wide_integer('an i64 value leaves checked arithmetic')
