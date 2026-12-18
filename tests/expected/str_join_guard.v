module main

import math

pub struct Worker {
pub mut:
	name string
}

fn (mut self Worker) init(name string) {
	self.name = name
}

fn (self Worker) join() string {
	return 'joined ' + self.name
}

pub fn py2v_new_worker(name string) Worker {
	mut py2v_instance := Worker{}
	py2v_instance.init(name)
	return py2v_instance
}

pub struct Pair {
pub mut:
	sep string
}

fn (mut self Pair) init(sep string) {
	self.sep = sep
}

fn (self Pair) join(a string, b string) string {
	return a + self.sep + b
}

pub fn py2v_new_pair(sep string) Pair {
	mut py2v_instance := Pair{}
	py2v_instance.init(sep)
	return py2v_instance
}

fn combine(flag bool) string {
	return ['a', 'b'].join((if flag { '-' } else { '+' }))
}

fn main_func() {
	println(['a', 'b'].join(','))
	sep := '-'
	parts := ['x', 'y', 'z']
	println(parts.join(sep))
	println(combine(true))
	println(combine(false))
	println(['a', 'b'].join(' , '.trim(' \t\n\r\u000b\u000c\u001c\u001d\u001e\u001f\u0085\u00a0\u1680\u2000\u2001\u2002\u2003\u2004\u2005\u2006\u2007\u2008\u2009\u200a\u2028\u2029\u202f\u205f\u3000')))
	println(parts.join('${sep}'))
	println(['a', 'b'].join((12).str()))
	w := py2v_new_worker('w1')
	println(w.join())
	p := py2v_new_pair('+')
	println(p.join('left', 'right'))
	println(int(math.floor(f64(2.5))))
}

fn main() {
	main_func()
}
