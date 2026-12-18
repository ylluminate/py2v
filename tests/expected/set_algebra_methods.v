module main

import arrays

pub struct Bag {
pub mut:
	items []int
}

fn (mut self Bag) init(items []int) {
	self.items = items
}

fn (self Bag) union(other Bag) Bag {
	return py2v_new_bag(arrays.flatten[int]([self.items, other.items]))
}

pub fn py2v_new_bag(items []int) Bag {
	mut py2v_instance := Bag{}
	py2v_instance.init(items)
	return py2v_instance
}

fn show(values []int) []int {
	return values.sorted()
}

fn show_text(values []string) []string {
	return values.sorted()
}

fn tagged(label string, values []int) []int {
	println(label)
	return values
}

fn main_func() {
	a := [1, 2, 3, 4]
	b := [3, 4, 5, 6]
	empty := py2v_set_difference1(a, a)
	far := [10, 20]
	println(show(py2v_set_union1(a, b)))
	println(show(py2v_set_intersection1(a, b)))
	println(show(py2v_set_difference1(a, b)))
	println(show(py2v_set_difference1(b, a)))
	println(show(py2v_set_symmetric_difference1(a, b)))
	println(show(py2v_set_union1(a, [7, 8, 1])))
	println(show(py2v_set_intersection1(a, [4, 1, 9])))
	println(show(py2v_set_difference1(a, empty)))
	println(show(py2v_set_union1(empty, far)))
	println(show(py2v_set_intersection1(empty, a)))
	println(show(py2v_set_symmetric_difference1(a, a)))
	println([(if py2v_set_issubset1(a, a) { 'True' } else { 'False' }).str(),
		(if py2v_set_issuperset1(a, a) { 'True' } else { 'False' }).str(),
		(if py2v_set_isdisjoint1(a, a) { 'True' } else { 'False' }).str()].join(' '))
	println([(if py2v_set_issubset1(a, b) { 'True' } else { 'False' }).str(),
		(if py2v_set_issuperset1(a, [1, 2]) { 'True' } else { 'False' }).str(),
		(if py2v_set_isdisjoint1(a, far) { 'True' } else { 'False' }).str()].join(' '))
	println([(if py2v_set_issubset1(empty, a) { 'True' } else { 'False' }).str(),
		(if py2v_set_issuperset1(empty, a) { 'True' } else { 'False' }).str(),
		(if py2v_set_isdisjoint1(empty, empty) { 'True' } else { 'False' }).str()].join(' '))
	println([(if py2v_set_issubset1([1, 2], a) { 'True' } else { 'False' }).str(),
		(if py2v_set_issubset1(a, [1, 2, 3, 4, 5]) { 'True' } else { 'False' }).str()].join(' '))
	println('${show(a)} ${show(b)}')
	println(if py2v_set_issuperset1(tagged('left', a), tagged('right', [1])) {
		'True'
	} else {
		'False'
	})
	words := ['red', 'green', 'blue']
	warm := ['red', 'orange']
	println(show_text(py2v_set_union1(words, warm)))
	println(show_text(py2v_set_intersection1(words, warm)))
	println(show_text(py2v_set_difference1(words, warm)))
	println(show_text(py2v_set_symmetric_difference1(words, warm)))
	println([(if py2v_set_issubset1(words, warm) { 'True' } else { 'False' }).str(),
		(if py2v_set_issuperset1(words, ['red']) { 'True' } else { 'False' }).str(),
		(if py2v_set_isdisjoint1(words, ['pink']) { 'True' } else { 'False' }).str()].join(' '))
	println('${show_text(words)} ${show_text(warm)}')
	joined := py2v_new_bag([1, 2]).union(py2v_new_bag([2, 3]))
	println(joined.items)
}

fn py2v_set_difference1[T](a []T, b []T) []T {
	return a.filter(it !in b)
}

fn py2v_set_union1[T](a []T, b []T) []T {
	mut out := a.clone()
	for x in b {
		if x !in out {
			out << x
		}
	}
	return out
}

fn py2v_set_intersection1[T](a []T, b []T) []T {
	return a.filter(it in b)
}

fn py2v_set_symmetric_difference1[T](a []T, b []T) []T {
	mut out := a.filter(it !in b)
	for x in b {
		if x !in a && x !in out {
			out << x
		}
	}
	return out
}

fn py2v_set_issubset1[T](a []T, b []T) bool {
	return a.all(it in b)
}

fn py2v_set_issuperset1[T](a []T, b []T) bool {
	return b.all(it in a)
}

fn py2v_set_isdisjoint1[T](a []T, b []T) bool {
	return !a.any(it in b)
}

fn main() {
	main_func()
}
