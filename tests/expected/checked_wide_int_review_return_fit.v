module main

fn large() int {
	return i64(9223372036854775807)
}

fn small() int {
	return -i64(9223372036854775807)
}

@[noreturn]
fn py2v_integer_overflow1(site string, operation string) {
	flush_stdout()
	eprintln('py2v_integer_overflow: ${site}: ${operation} exceeds the V int range')
	exit(1)
}

@[inline]
fn py2v_integer_sub1(a int, b int, site string, operation string) int {
	max := int(9223372036854775807)
	min := -max - 1
	if (b > 0 && a < min + b) || (b < 0 && a > max + b) { py2v_integer_overflow1(site, operation) }
	return a - b
}

@[inline]
fn py2v_integer_add1(a int, b int, site string, operation string) int {
	max := int(9223372036854775807)
	min := -max - 1
	if (b > 0 && a > max - b) || (b < 0 && a < min - b) { py2v_integer_overflow1(site, operation) }
	return a + b
}

fn main() {
	println((py2v_integer_sub1(large(), 1, 'checked_wide_int_review_return_fit.py:9', 'subtraction') + 1).str() + ' ' + (py2v_integer_add1(small(), 0, 'checked_wide_int_review_return_fit.py:9', 'addition')).str() + ' ' + (py2v_integer_sub1(0, small(), 'checked_wide_int_review_return_fit.py:9', 'negation')).str() + ' ' + (py2v_integer_sub1(small(), 1, 'checked_wide_int_review_return_fit.py:9', 'subtraction')).str())
}
