module main

import datatypes

fn main_func() {
	d := py2v_unsupported_defaultdict('`d` is deleting a missing key would not raise KeyError')
	d.delete('absent')
	println('survived')
}

fn main() {
	main_func()
}
