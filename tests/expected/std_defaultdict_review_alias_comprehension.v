module main

// TODO(py2v): no V equivalent for import string
// Provide one in python_to_v_import (types.v) or port the module.

pub struct Box {
pub mut:
	digits string
}

fn (mut self Box) init(digits string) {
	self.digits = digits
}

pub fn py2v_new_box(digits string) Box {
	mut py2v_instance := Box{}
	py2v_instance.init(digits)
	return py2v_instance
}

fn main_func() {
	boxes := [py2v_new_box('one'), py2v_new_box('two')]
	println(boxes.map(it.digits))
}

fn main() {
	main_func()
}
