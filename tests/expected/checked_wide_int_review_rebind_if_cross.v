module main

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

fn main() {
	n := 1
	mut m := 5
	if n > 0 {
		m = i64(9223372036854775807)
	}
	println(py2v_integer_add1(m, 1, 'checked_wide_int_review_rebind_if_cross.py:5', 'addition'))
}
