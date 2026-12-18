module main

import math

pub struct Tagged {
pub mut:
	tags []string
}

fn (mut self Tagged) init() {
	self.tags = ['base']
}

fn (mut self Tagged) tag(name string) {
	py2v_set_add1[string](mut self.tags, name)
}

fn (mut self Tagged) untag(name string) {
	py2v_set_discard1[string](mut self.tags, name)
}

pub fn py2v_new_tagged() Tagged {
	mut py2v_instance := Tagged{}
	py2v_instance.init()
	return py2v_instance
}

pub struct Bag {
pub mut:
	items []int
}

fn (mut self Bag) init() {
	self.items = []int{}
}

fn (mut self Bag) add(x int) {
	self.items << x
}

fn (mut self Bag) discard(x int) {
	if (x in self.items) {
		self.items.delete(self.items.index(x))
	}
}

pub fn py2v_new_bag() Bag {
	mut py2v_instance := Bag{}
	py2v_instance.init()
	return py2v_instance
}

fn mark(mut seen []int, v_ int) {
	py2v_set_add1[int](mut seen, v_)
}

fn add_external_tag(mut target Tagged, name string) {
	py2v_set_add1[string](mut target.tags, name)
}

fn main_func() {
	mut s := [1, 2]
	py2v_set_add1(mut s, 3)
	py2v_set_add1(mut s, 2)
	println((s.len).str() + ' ' + (if (3 in s) { 'True' } else { 'False' }).str() + ' ' + (if (2 in s) {
		'True'
	} else {
		'False'
	}).str() + ' ' + (py2v_integer_inferred_sum1(s, 0, 'set_add_discard.py:41')).str())
	py2v_set_discard1(mut s, 1)
	py2v_set_discard1(mut s, 99)
	println((s.len).str() + ' ' + (if (1 in s) { 'True' } else { 'False' }).str() + ' ' + (if (2 in s) {
		'True'
	} else {
		'False'
	}).str() + ' ' + (if (99 in s) { 'True' } else { 'False' }).str())
	mut seen := [0]
	mark(mut seen, 5)
	mark(mut seen, 5)
	mark(mut seen, 7)
	println((seen.len).str() + ' ' + (if (5 in seen) { 'True' } else { 'False' }).str() + ' ' + (if (7 in seen) {
		'True'
	} else {
		'False'
	}).str() + ' ' + (py2v_integer_inferred_sum1(seen, 0, 'set_add_discard.py:49')).str())
	mut words := ['a']
	py2v_set_add1(mut words, 'b')
	py2v_set_add1(mut words, 'a')
	py2v_set_discard1(mut words, 'a')
	py2v_set_discard1(mut words, 'zz')
	println((words.len).str() + ' ' + (if ('a' in words) { 'True' } else { 'False' }).str() + ' ' + (if ('b' in words) {
		'True'
	} else {
		'False'
	}).str() + ' ' + (if ('zz' in words) { 'True' } else { 'False' }).str())
	mut t := py2v_new_tagged()
	t.tag('x')
	t.tag('y')
	t.tag('x')
	t.untag('y')
	t.untag('q')
	add_external_tag(mut t, 'ext')
	py2v_set_add1[string](mut t.tags, 'direct')
	println((t.tags.len).str() + ' ' + (if ('x' in t.tags) { 'True' } else { 'False' }).str() + ' ' + (if ('y' in t.tags) {
		'True'
	} else {
		'False'
	}).str() + ' ' + (if ('base' in t.tags) { 'True' } else { 'False' }).str() + ' ' + (if ('ext' in t.tags) {
		'True'
	} else {
		'False'
	}).str() + ' ' + (if ('direct' in t.tags) { 'True' } else { 'False' }).str())
	mut t2 := py2v_new_tagged()
	add_external_tag(mut t2, 'only')
	println((t2.tags.len).str() + ' ' + (if ('only' in t2.tags) { 'True' } else { 'False' }).str())
	mut b := py2v_new_bag()
	b.add(4)
	b.add(4)
	b.discard(4)
	b.discard(9)
	println(b.items)
}

fn py2v_set_add1[T](mut items []T, value T) {
	if value !in items {
		items << value
	}
}

fn py2v_set_discard1[T](mut items []T, value T) {
	idx := items.index(value)
	if idx >= 0 {
		items.delete(idx)
	}
}

@[noreturn]
fn py2v_integer_overflow1(site string, operation string) {
	flush_stdout()
	eprintln('py2v_integer_overflow: ${site}: ${operation} exceeds the V int range')
	exit(1)
}

@[inline]
fn py2v_integer_add1(a int, b int, site string, operation string) int {
	max := int(9223372036854775807)
	min := -max - 1
	if (b > 0 && a > max - b) || (b < 0 && a < min - b) { py2v_integer_overflow1(site, operation) }
	return a + b
}

fn py2v_integer_sum1[T](items []T, start int, site string) int {
	$if (T is $int && T !is u64) || T is bool {
		mut total := start
		for item in items { total = py2v_integer_add1(total, int(item), site, 'sum') }
		return total
	} $else {
		$compile_error('py2v_unsupported_integer_sum: expected native integer elements')
	}
}

fn py2v_integer_inferred_sum1[T](items []T, start int, site string) T {
	$if T is u64 {
		$compile_error('py2v_unsupported_wide_integer: sum may exceed u64')
	} $else $if T is $int {
		value := py2v_integer_sum1(items, start, site)
		if value < int(math.minof[T]()) || value > int(math.maxof[T]()) {
			py2v_integer_overflow1(site, 'integer narrowing')
		}
		return T(value)
	} $else $if T is $float {
		$compile_error('py2v_unsupported_unproven_float_sum: Python element types are not proven')
	} $else {
		$compile_error('py2v_unsupported_integer_sum: expected native integer elements')
	}
}

fn main() {
	main_func()
}
