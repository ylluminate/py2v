module main

pub struct Tagged {
pub mut:
	tags []string
}

fn (mut self Tagged) init() {
	self.tags = ['red']
}

fn (mut self Tagged) tag(extra []string) {
	py2v_set_update1(mut self.tags, extra)
}

pub fn py2v_new_tagged() Tagged {
	mut py2v_instance := Tagged{}
	py2v_instance.init()
	return py2v_instance
}

pub struct Meter {
pub mut:
	total int
}

fn (mut self Meter) init() {
	self.total = 0
}

fn (mut self Meter) update(v_ int) int {
	self.total += v_
	return self.total
}

pub fn py2v_new_meter() Meter {
	mut py2v_instance := Meter{}
	py2v_instance.init()
	return py2v_instance
}

fn merge(mut dst []int, src []int) {
	py2v_set_update1(mut dst, src)
}

fn members(values []int) []int {
	return []int{len: 12, init: index}.filter((it in values)).map(it)
}

fn main_func() {
	mut seen := [1, 2, 3]
	more := [3, 4, 5]
	py2v_set_update1(mut seen, more)
	println('${seen.len} ${members(seen)}')
	py2v_set_update1(mut seen, [5, 6, 6, 7])
	println('${seen.len} ${members(seen)}')
	println((seen.len).str() + ' ' + (if (7 in seen) { 'True' } else { 'False' }).str() + ' ' + (if (8 in seen) {
		'True'
	} else {
		'False'
	}).str())
	mut dst := [10, 2]
	merge(mut dst, [2, 11])
	println('${dst.len} ${members(dst)}')
	mut t := py2v_new_tagged()
	t.tag(['blue', 'red'])
	t.tag(['green'])
	println((t.tags.len).str() + ' ' + (['blue', 'green', 'red', 'white'].filter((it in t.tags))).str())
	mut m := py2v_new_meter()
	println('${m.update(4)} ${m.update(6)}')
}

fn py2v_set_update1[T](mut items []T, other []T) {
	for x in other {
		if x !in items {
			items << x
		}
	}
}

fn main() {
	main_func()
}
