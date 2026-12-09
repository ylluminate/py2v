module main

import datatypes

fn main_func() {
	mut d := py2v_unsupported_defaultdict('`d` is deleting a missing key would not raise KeyError')
	d['a'] = 1
	d['b'] += 2
	x := d['c']
	d.delete('a')
	println('${d} ${d.len} ${x}')
	py2v_unsupported_defaultdict('`q` is deleting a missing key would not raise KeyError')
	q['k'] += 'v'
	// del q['k']  // unsupported: unknown subscript container
	println('${q} ${q.len}')
	println((if q['k'] == '' { 'True' } else { 'False' }).str() + ' ' + (q.len).str())
	mut g := py2v_unsupported_defaultdict('`g` is deleting a missing key would not raise KeyError')
	g['x'] << 1
	g.delete('x')
	println(g)
}

fn main() {
	main_func()
}
