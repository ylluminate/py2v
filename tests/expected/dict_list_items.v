module main

import pyrt

// TODO(py2v): 1 except handler(s) need a V Result equivalent:
//   except KeyError (1 stmt)

pub struct Node {
pub mut:
	value int
}

fn (mut self Node) init(value int) {
	self.value = value
}

pub fn py2v_new_node(value int) Node {
	mut py2v_instance := Node{}
	py2v_instance.init(value)
	return py2v_instance
}

pub struct Table {
pub mut:
	rows map[string][]int
}

fn (mut self Table) init() {
	self.rows = map[string][]int{
		'a': [1, 2, 3]
	}
}

fn (mut self Table) slot(key string) int {
	self.rows[py2v_map_key1(self.rows, key)] << 0
	return self.rows[py2v_map_key1(self.rows, key)].len - 1
}

fn (mut self Table) fill(key string, back int) {
	py2v_range_stop1 := int(self.rows[py2v_map_key1(self.rows, key)].len)
	for i in int(0) .. py2v_range_stop1 {
		self.rows[py2v_map_key1(self.rows, key)][i] = py2v_integer_mul1(self.rows[py2v_map_key1(self.rows, key)][i], 10, 'dict_list_items.py:16', 'multiplication')
	}
	py2v_key2 := py2v_map_key1(self.rows, key)
	mut py2v_idx3 := -back
	if py2v_idx3 < 0 { py2v_idx3 += self.rows[py2v_key2].len }
	self.rows[py2v_key2][py2v_idx3] = 8
	py2v_key4 := py2v_map_key1(self.rows, key)
	mut py2v_idx5 := self.slot(key)
	if py2v_idx5 < 0 { py2v_idx5 += self.rows[py2v_key4].len }
	self.rows[py2v_key4][py2v_idx5] = 9
}

pub fn py2v_new_table() Table {
	mut py2v_instance := Table{}
	py2v_instance.init()
	return py2v_instance
}

fn pick(key int) int {
	println('key ${key}')
	return key
}

fn show(value int) int {
	println('value ${value}')
	return value
}

fn put(mut table map[string]int, value int) int {
	table['b'] = value
	return value
}

fn py2v_map_key1[K, V](m map[K]V, key K) K {
	if key !in m { pyrt.fail(pyrt.key_error(pyrt.box(key))) }
	return key
}

@[noreturn]
fn py2v_integer_overflow1(site string, operation string) {
	flush_stdout()
	eprintln('py2v_integer_overflow: ${site}: ${operation} exceeds the V int range')
	exit(1)
}

@[inline]
fn py2v_integer_mul1(a int, b int, site string, operation string) int {
	max := int(9223372036854775807)
	min := -max - 1
	if (a > 0 && ((b > 0 && a > max / b) || b < min / a)) || (a < 0 && ((b > 0 && a < min / b) || (b < 0 && a < max / b))) {
		py2v_integer_overflow1(site, operation)
	}
	return a * b
}

fn py2v_native_list_get1[T](items []T, i i64) T {
	return items[if i < 0 { items.len + i } else { i }]
}

fn py2v_map_get1[K, V](m map[K]V, key K) V {
	if value := m[key] { return value }
	pyrt.fail(pyrt.key_error(pyrt.box(key)))
}

fn py2v_map_key_checked1[K, V](m map[K]V, key K) !K {
	if key !in m { return pyrt.key_error(pyrt.box(key)) }
	return key
}

fn main() {
	mut rows := map[int][]int{
		1: [10, 20, 30]
		2: [5]
	}
	back := 2
	println('${py2v_native_list_get1[int](rows[py2v_map_key1(rows, pick(1))], -1)} ${py2v_native_list_get1[int](rows[py2v_map_key1(rows, pick(1))], -back)} ${rows[py2v_map_key1(rows, pick(2))][0]}')
	py2v_item6 := show(31)
	py2v_key7 := py2v_map_key1(rows, pick(1))
	rows[py2v_key7][rows[py2v_key7].len - 1] = py2v_item6
	py2v_item8 := back
	py2v_key9 := py2v_map_key1(rows, pick(1))
	mut py2v_idx10 := -back
	if py2v_idx10 < 0 { py2v_idx10 += rows[py2v_key9].len }
	rows[py2v_key9][py2v_idx10] = py2v_item8
	py2v_item11 := show(11)
	py2v_key12 := py2v_map_key1(rows, pick(1))
	mut py2v_idx13 := pick(0)
	if py2v_idx13 < 0 { py2v_idx13 += rows[py2v_key12].len }
	rows[py2v_key12][py2v_idx13] = py2v_item11
	py2v_key14 := py2v_map_key1(rows, pick(2))
	rows[py2v_key14][rows[py2v_key14].len - 1] = 6
	rows[py2v_map_key1(rows, 1)][rows[py2v_map_key1(rows, 1)].len - 1] += 1
	rows[py2v_map_key1(rows, 2)][0] = 7
	println(rows)
	mut named := map[int]&pyrt.ListRef[int]{
		1: pyrt.list_ref[int]([1, 2])
		2: pyrt.list_ref[int]([3])
	}
	mut other := py2v_map_get1(named, 1)
	other.items << 4
	py2v_item15 := show(5)
	mut py2v_list16 := py2v_map_get1(named, pick(1))
	mut py2v_idx17 := -back
	if py2v_idx17 < 0 { py2v_idx17 += py2v_list16.items.len }
	py2v_list16.items[py2v_idx17] = py2v_item15
	println('${py2v_native_list_get1[int](py2v_map_get1(named, pick(1)).items, -back)} ${other.items.str()} ${pyrt.str(pyrt.box(named))}')
	mut grid := map[string]map[int][]string{
		'x': {
			1: ['a', 'b']
		}
	}
	py2v_item18 := 'c'.repeat(show(2))
	py2v_key19 := py2v_map_key1(grid, 'x')
	py2v_key20 := py2v_map_key1(grid[py2v_key19], pick(1))
	grid[py2v_key19][py2v_key20][grid[py2v_key19][py2v_key20].len - 1] = py2v_item18
	println(grid.str() + ' ' + (py2v_native_list_get1[string](grid[py2v_map_key1(grid, 'x')][py2v_map_key1(grid[py2v_map_key1(grid, 'x')], pick(1))], -1)).str())
	mut nodes := map[int][]Node{
		1: [py2v_new_node(1), py2v_new_node(2)]
	}
	nodes[py2v_map_key1(nodes, 1)][nodes[py2v_map_key1(nodes, 1)].len - 1].value = 3
	println(nodes[py2v_map_key1(nodes, 1)][nodes[py2v_map_key1(nodes, 1)].len - 1].value)
	mut lists := map[int][][]int{
		1: [[1], [2]]
	}
	py2v_item21 := [show(3), 4]
	py2v_key22 := py2v_map_key1(lists, pick(1))
	lists[py2v_key22][lists[py2v_key22].len - 1] = py2v_item21
	lists[py2v_map_key1(lists, 1)][lists[py2v_map_key1(lists, 1)].len - 1] << 5
	println(lists)
	mut table := py2v_new_table()
	table.fill('a', 3)
	println((table.rows).str() + ' ' + (py2v_native_list_get1[int](table.rows[py2v_map_key1(table.rows, 'a')], -1)).str())
	mut order := map[string]int{
		'a': 1
		'b': 2
	}
	println((py2v_native_list_get1[int](rows[1], -1)).str() + ' ' + (put(mut order, order['a'] + 10) + order['b']).str())
	// except handlers are not translated: see the TODO(py2v) note above
	//   except KeyError: 1 statement(s) need an `or { ... }` equivalent
	mut py2v_err_2 := ?IError(none)
	py2v_try_2: for {
		println(py2v_native_list_get1[int](rows[py2v_map_key_checked1(rows, pick(1)) or {
			py2v_err_2 = err
			break py2v_try_2
		}], -1))
		py2v_item23 := show(7)
		py2v_key24 := py2v_map_key_checked1(rows, pick(4)) or {
			py2v_err_2 = err
			break py2v_try_2
		}
		rows[py2v_key24][rows[py2v_key24].len - 1] = py2v_item23
		break
	}
	if py2v_raised_2 := py2v_err_2 {
		if error := pyrt.caught(py2v_raised_2, 'KeyError') {
			println('missing ${error}')
		} else {
			pyrt.fail(py2v_raised_2)
		}
	}
	mut py2v_err_1 := ?IError(none)
	py2v_try_1: for {
		println(py2v_native_list_get1[int](rows[py2v_map_key_checked1(rows, pick(5)) or {
			py2v_err_1 = err
			break py2v_try_1
		}], -1))
		break
	}
	if py2v_raised_1 := py2v_err_1 {
		if error := pyrt.caught(py2v_raised_1, 'KeyError') {
			println('missing ${error}')
		} else {
			pyrt.fail(py2v_raised_1)
		}
	}
}
