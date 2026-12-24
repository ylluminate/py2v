module main

fn main_func() {
	println('main')
}

fn twice(n int) int {
	return py2v_integer_mul1(2, n, 'main_guard_order.py:7', 'multiplication')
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

fn main() {
	mut total := 1
	println('first ${total}')
	main_func()
	total = twice(4)
	println('after ${total}')
	if '__main__' == '__main__' {
		println('last ${twice(total)}')
	}
}
