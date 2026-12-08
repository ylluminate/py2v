module main

@[noreturn]
fn py2v_integer_overflow1(site string, operation string) {
	flush_stdout()
	eprintln('py2v_integer_overflow: ${site}: ${operation} exceeds the V int range')
	exit(1)
}

@[inline]
fn py2v_integer_mul_i641(a i64, b i64, site string, operation string) i64 {
	max := i64(9223372036854775807)
	min := -max - 1
	if (a > 0 && ((b > 0 && a > max / b) || b < min / a)) || (a < 0 && ((b > 0 && a < min / b) || (b < 0 && a < max / b))) {
		py2v_integer_overflow1(site, operation)
	}
	return a * b
}

fn main() {
	mut v_ := 1
	v_ = py2v_integer_mul_i641(v_, i64(9223372036854775807), 'checked_wide_int_product_refuse_augmented.py:2', 'multiplication')
	println(v_ + 1)
}

const py2v_unsupported_wide_integer_guard1 = py2v_unsupported_wide_integer('an i64 value leaves checked arithmetic')
