module main

import datatypes

fn grow() {
	mut g := py2v_unsupported_defaultdict('`g` is read again while still in use')
	g['a'] << g.len
	println(g)
}

fn add() {
	mut d := py2v_unsupported_defaultdict('`d` is read again while still in use')
	mut py2v_container1 := &d
	py2v_index2 := 'a'
	py2v_old3 := (*py2v_container1)[py2v_index2]
	py2v_aug_result4 := py2v_old3 + (d['b'] + 1)
	(*py2v_container1)[py2v_index2] = py2v_aug_result4
	println(d)
}

fn show() {
	d := py2v_unsupported_defaultdict('`d` is read again while still in use')
	println(d.str() + ' ' + (d['new']).str())
}

fn main_func() {
	grow()
	add()
	show()
}

fn main() {
	main_func()
}
