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

fn py2v_integer_power_i641(a i64, b i64, site string) i64 {
	if b < 0 { panic('py2v_unsupported_integer_power: a negative exponent needs a float result') }
	mut base, mut exponent := a, b
	mut result := 1
	for exponent != 0 {
		if exponent & 1 != 0 {
			result = py2v_integer_mul_i641(result, base, site, 'power')
		}
		exponent >>= 1
		if exponent != 0 {
			base = py2v_integer_mul_i641(base, base, site, 'power')
		}
	}
	return result
}

@[inline]
fn py2v_integer_sub_i641(a i64, b i64, site string, operation string) i64 {
	max := i64(9223372036854775807)
	min := -max - 1
	if (b > 0 && a < min + b) || (b < 0 && a > max + b) { py2v_integer_overflow1(site, operation) }
	return a - b
}

@[inline]
fn py2v_integer_left_shift_i641(a i64, b i64, site string) i64 {
	if b < 0 { panic('ValueError: negative shift count') }
	if a == 0 { return 0 }
	max := i64(9223372036854775807)
	min := -max - 1
	if b == 63 && a == -1 { return min }
	if b >= 63 || a > (max >> b) || a < (min >> b) {
		py2v_integer_overflow1(site, 'left shift')
	}
	return a * (i64(1) << b)
}

fn main() {
	half := i64(4611686018427387903)
	root := i64(3037000499)
	two := 2
	println((py2v_integer_mul_i641(half, two, 'checked_wide_int_mul_pow_shift.py:4', 'multiplication')).str() + ' ' + (py2v_integer_mul_i641(half, -2, 'checked_wide_int_mul_pow_shift.py:4', 'multiplication')).str() + ' ' + (py2v_integer_mul_i641(two, half, 'checked_wide_int_mul_pow_shift.py:4', 'multiplication')).str())
	println((py2v_integer_power_i641(root, 2, 'checked_wide_int_mul_pow_shift.py:5')).str() + ' ' + (py2v_integer_mul_i641(py2v_integer_sub_i641(py2v_integer_sub_i641(0, half, 'checked_wide_int_mul_pow_shift.py:5', 'negation'), 1, 'checked_wide_int_mul_pow_shift.py:5', 'subtraction'), two, 'checked_wide_int_mul_pow_shift.py:5', 'multiplication')).str())
	base := i64(5000000000)
	println(py2v_integer_mul_i641(base, 1844674407, 'checked_wide_int_mul_pow_shift.py:7', 'multiplication'))
	shifted := i64(2305843009213693951)
	println((py2v_integer_left_shift_i641(shifted, 2, 'checked_wide_int_mul_pow_shift.py:9')).str() + ' ' + (py2v_integer_left_shift_i641(py2v_integer_sub_i641(0, shifted, 'checked_wide_int_mul_pow_shift.py:9', 'negation'), 2, 'checked_wide_int_mul_pow_shift.py:9')).str())
	mut product := i64(4611686018427387903)
	product = py2v_integer_mul_i641(product, two, 'checked_wide_int_mul_pow_shift.py:11', 'multiplication')
	println(product)
	mut power := i64(3037000499)
	power = py2v_integer_power_i641(power, 2, 'checked_wide_int_mul_pow_shift.py:14')
	println(power)
	mut bits := i64(2305843009213693952)
	bits = py2v_integer_sub_i641(0, bits, 'checked_wide_int_mul_pow_shift.py:17', 'negation')
	bits = py2v_integer_left_shift_i641(bits, 2, 'checked_wide_int_mul_pow_shift.py:18')
	println(bits)
}
