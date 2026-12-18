module main

import math
import strconv

fn pascal_row(n int) []int {
	return py2v_range_array1(0, py2v_range_bound1(n + 1), 1).map(py2v_integer_comb1(n, it, 'math_comb_perm.py:6'))
}

fn arrangements(n int, k int) int {
	return math.divide_floored(py2v_integer_perm1(n, k, 'math_comb_perm.py:10'), py2v_integer_factorial1(k, 'math_comb_perm.py:10')).quot
}

@[inline]
fn py2v_range_bound1[T](value T) int {
	$if T is $int || T is bool {
		return int(value)
	} $else $if T is $sumtype {
		$for variant in T.variants {
			$if variant is $int || variant is bool {
				if value is variant {
					return int(value)
				}
			}
		}
		panic('TypeError: range needs integer bounds')
	} $else {
		$compile_error('py2v_unsupported_range_bound: range needs integer bounds')
	}
}

fn py2v_range_array1(start int, stop int, step int) []int {
	if step == 0 {
		panic('ValueError: range() arg 3 must not be zero')
	}
	mut values := []int{}
	for current := start; if step > 0 { current < stop } else { current > stop }; current += step {
		values << current
		if step > 0 {
			if u64(step) >= u64(stop) - u64(current) { break }
		} else if u64(0) - u64(step) >= u64(current) - u64(stop) {
			break
		}
	}
	return values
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

fn py2v_integer_comb1(n int, k int, site string) int {
	if n < 0 { panic('ValueError: n must be a non-negative integer') }
	if k < 0 { panic('ValueError: k must be a non-negative integer') }
	if k > n { return 0 }
	r := if k > n - k { n - k } else { k }
	mut result := 1
	for i in 1 .. r + 1 {
		mut g := result
		mut d := i
		for d != 0 { g, d = d, g % d }
		result = py2v_integer_mul1(result / g, (n - r + i) / (i / g), site, 'comb')
	}
	return result
}

fn py2v_integer_perm1(n int, k ?int, site string) int {
	if n < 0 && k == none { panic('ValueError: factorial() not defined for negative values') }
	count := k or { n }
	if n < 0 { panic('ValueError: n must be a non-negative integer') }
	if count < 0 { panic('ValueError: k must be a non-negative integer') }
	if count > n { return 0 }
	mut result := 1
	for i in 0 .. count { result = py2v_integer_mul1(result, n - i, site, 'perm') }
	return result
}

@[inline]
fn py2v_integer_factorial1(value int, site string) int {
	if value < 0 { panic('ValueError: factorial() not defined for negative values') }
	if value > 20 { py2v_integer_overflow1(site, 'factorial') }
	return int(math.factoriali(value))
}

@[inline]
fn py2v_integer_add1(a int, b int, site string, operation string) int {
	max := int(9223372036854775807)
	min := -max - 1
	if (b > 0 && a > max - b) || (b < 0 && a < min - b) { py2v_integer_overflow1(site, operation) }
	return a + b
}

fn py2v_float_text1[T](value T) string {
	$if T is $float {
		scientific := strconv.f64_to_str(f64(value), 16)
		marker := scientific.index('e') or { return scientific.trim_left('+') }
		exponent := scientific[marker + 1..].int()
		if exponent < -4 || exponent >= 16 {
			return scientific
		}
		sign := if scientific.starts_with('-') { '-' } else { '' }
		digits := scientific[sign.len..marker].replace('.', '')
		point := exponent + 1
		if point <= 0 {
			return sign + '0.' + '0'.repeat(-point) + digits
		}
		if point >= digits.len {
			return sign + digits + '0'.repeat(point - digits.len) + '.0'
		}
		return sign + digits[..point] + '.' + digits[point..]
	} $else {
		return value.str()
	}
}

fn main() {
	println([(py2v_integer_comb1(0, 0, 'math_comb_perm.py:13')).str(),
		(py2v_integer_comb1(5, 0, 'math_comb_perm.py:13')).str(),
		(py2v_integer_comb1(5, 2, 'math_comb_perm.py:13')).str(),
		(py2v_integer_comb1(5, 5, 'math_comb_perm.py:13')).str(),
		(py2v_integer_comb1(5, 6, 'math_comb_perm.py:13')).str()].join(' '))
	println([(py2v_integer_comb1(60, 30, 'math_comb_perm.py:14')).str(),
		(py2v_integer_comb1(66, 33, 'math_comb_perm.py:14')).str()].join(' '))
	println([(py2v_integer_perm1(0, none, 'math_comb_perm.py:15')).str(),
		(py2v_integer_perm1(5, none, 'math_comb_perm.py:15')).str(),
		(py2v_integer_perm1(5, none, 'math_comb_perm.py:15')).str(),
		(py2v_integer_perm1(5, 0, 'math_comb_perm.py:15')).str()].join(' '))
	println([(py2v_integer_perm1(5, 2, 'math_comb_perm.py:16')).str(),
		(py2v_integer_perm1(5, 6, 'math_comb_perm.py:16')).str(),
		(py2v_integer_perm1(20, none, 'math_comb_perm.py:16')).str(),
		(py2v_integer_perm1(7, 3, 'math_comb_perm.py:16')).str()].join(' '))
	println(pascal_row(6))
	mut total := 0
	for size in int(0) .. int(4) {
		py2v_old1 := total
		py2v_aug_result2 := py2v_integer_add1(py2v_old1, int(py2v_integer_add1(py2v_integer_comb1(10, size, 'math_comb_perm.py:20'), py2v_integer_perm1(4, size, 'math_comb_perm.py:20'), 'math_comb_perm.py:20', 'addition')), 'math_comb_perm.py:20', 'addition')
		total = py2v_aug_result2
	}
	println(total.str() + ' ' + (if arrangements(9, 4) == py2v_integer_comb1(9, 4, 'math_comb_perm.py:21') {
		'True'
	} else {
		'False'
	}).str())
	println((py2v_float_text1(f64(py2v_integer_comb1(5, 1, 'math_comb_perm.py:22')) / 2)).str() + ' ' + (py2v_float_text1(f64(py2v_integer_perm1(5, 1, 'math_comb_perm.py:22')) / 2)).str())
}
