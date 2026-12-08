module main

import datatypes

// TODO(py2v): 1 except handler(s) need a V Result equivalent:
//   except TypeError (1 stmt)

fn main_func() {
	mut d := py2v_unsupported_defaultdict('`d` is used in `{d}`')
	d['a'] = 1
	println([d].len)
	// except handlers are not translated: see the TODO(py2v) note above
	//   except TypeError: 1 statement(s) need an `or { ... }` equivalent
}

fn main() {
	main_func()
}
