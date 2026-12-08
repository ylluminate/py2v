module main

import datatypes

fn add(mut items []int) {
	items << 5
}

fn borrow() {
	g := py2v_unsupported_defaultdict('`g` is handing out a list that could be changed')
	add(mut g['a'])
	println(g['a'])
}

fn pop() {
	mut g := py2v_unsupported_defaultdict('`g` is handing out a list that could be changed')
	g['a'] << 3
	g['a'] << 1
	py2v_list_pop1[int](mut g['a'], 0)
	println(g['a'])
}

fn sliced() {
	mut g := py2v_unsupported_defaultdict('`g` is handing out a list that could be changed')
	g['a'] << 3
	mut x := g['a'][..]
	x[0] = 9
	println(x.str() + ' ' + (g['a']).str())
}

fn loops() {
	d := py2v_unsupported_defaultdict('`d` is used in a comprehension with several loops')
	keys := ['a', 'b']
	println(keys.map(d[it]).len)
}

fn main_func() {
	borrow()
	pop()
	sliced()
	loops()
}

fn py2v_list_pop1[T](mut items []T, index int) T {
	position := if index < 0 { items.len + index } else { index }
	if position < 0 || position >= items.len {
		message := if items.len == 0 { 'pop from empty list' } else { 'pop index out of range' }
		flush_stdout()
		eprintln('IndexError: ' + message)
		exit(1)
	}
	value := items[position]
	items.delete(position)
	return value
}

fn main() {
	main_func()
}
