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
fn py2v_integer_sub_i641(a i64, b i64, site string, operation string) i64 {
	max := i64(9223372036854775807)
	min := -max - 1
	if (b > 0 && a < min + b) || (b < 0 && a > max + b) { py2v_integer_overflow1(site, operation) }
	return a - b
}

@[inline]
fn py2v_integer_add_i641(a i64, b i64, site string, operation string) i64 {
	max := i64(9223372036854775807)
	min := -max - 1
	if (b > 0 && a > max - b) || (b < 0 && a < min - b) { py2v_integer_overflow1(site, operation) }
	return a + b
}

fn main() {
	println((py2v_integer_add_i641(py2v_integer_sub_i641(large(), 1, 'checked_wide_int_review_return_fit.py:9', 'subtraction'), 1, 'checked_wide_int_review_return_fit.py:9', 'addition')).str() + ' ' + (py2v_integer_add_i641(small(), 0, 'checked_wide_int_review_return_fit.py:9', 'addition')).str() + ' ' + (py2v_integer_sub_i641(0, small(), 'checked_wide_int_review_return_fit.py:9', 'negation')).str() + ' ' + (py2v_integer_sub_i641(small(), 1, 'checked_wide_int_review_return_fit.py:9', 'subtraction')).str())
}
