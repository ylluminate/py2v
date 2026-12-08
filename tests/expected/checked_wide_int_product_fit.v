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

@[inline]
fn py2v_integer_add1(a int, b int, site string, operation string) int {
	max := int(9223372036854775807)
	min := -max - 1
	if (b > 0 && a > max - b) || (b < 0 && a < min - b) { py2v_integer_overflow1(site, operation) }
	return a + b
}

fn main() {
	x := i64(4611686018427387904)
	y := py2v_integer_mul_i641(x, 1, 'checked_wide_int_product_fit.py:2', 'multiplication')
	n := 2
	println((py2v_integer_add_i641(py2v_integer_sub_i641(y, 1, 'checked_wide_int_product_fit.py:4', 'subtraction'), x, 'checked_wide_int_product_fit.py:4', 'addition')).str() + ' ' + (py2v_integer_mul_i641(py2v_integer_sub_i641(x, 1, 'checked_wide_int_product_fit.py:4', 'subtraction'), n, 'checked_wide_int_product_fit.py:4', 'multiplication')).str() + ' ' + ('${py2v_integer_add1(int(py2v_integer_mul_i641(py2v_integer_sub_i641(x, 1, 'checked_wide_int_product_fit.py:4', 'subtraction'), n, 'checked_wide_int_product_fit.py:4', 'multiplication')), 1, 'checked_wide_int_product_fit.py:4', 'addition')}').str())
}
