module main

@[noreturn]
fn py2v_integer_overflow1(site string, operation string) {
	flush_stdout()
	eprintln('py2v_integer_overflow: ${site}: ${operation} exceeds the V int range')
	exit(1)
}

@[inline]
fn py2v_integer_add_i641(a i64, b i64, site string, operation string) i64 {
	max := i64(9223372036854775807)
	min := -max - 1
	if (b > 0 && a > max - b) || (b < 0 && a < min - b) { py2v_integer_overflow1(site, operation) }
	return a + b
}

@[inline]
fn py2v_integer_sub_i641(a i64, b i64, site string, operation string) i64 {
	max := i64(9223372036854775807)
	min := -max - 1
	if (b > 0 && a < min + b) || (b < 0 && a > max + b) { py2v_integer_overflow1(site, operation) }
	return a - b
}

fn main() {
	mut n := 1
	n = i64(9223372036854775806)
	println((py2v_integer_add_i641(n, 1, 'checked_wide_int_review_rebind_fit.py:3', 'addition')).str() + ' ' + (py2v_integer_sub_i641(0, n, 'checked_wide_int_review_rebind_fit.py:3', 'negation')).str())
	mut m := 1
	if n > 0 {
		m = i64(9223372036854775806)
	}
	println((py2v_integer_add_i641(m, 1, 'checked_wide_int_review_rebind_fit.py:7', 'addition')).str() + ' ' + (py2v_integer_sub_i641(0, m, 'checked_wide_int_review_rebind_fit.py:7', 'negation')).str())
}
