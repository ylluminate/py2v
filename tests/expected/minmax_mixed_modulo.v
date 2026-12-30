module main

import math
import strconv

fn hi(a int, b f64) {
	println((py2v_numeric_mod1(py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], 1), Py2vNumber(int(3)), 'minmax_mixed_modulo.py:2')).str() + ' ' + (py2v_numeric_floor_div1(py2v_numeric_extreme1([
		Py2vNumber(a),
		Py2vNumber(b),
	], 1), Py2vNumber(int(3)), 'minmax_mixed_modulo.py:2')).str())
}

fn lo(a int, b f64) {
	println((py2v_numeric_mod1(py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], -1), Py2vNumber(int(3)), 'minmax_mixed_modulo.py:6')).str() + ' ' + (py2v_numeric_floor_div1(py2v_numeric_extreme1([
		Py2vNumber(a),
		Py2vNumber(b),
	], -1), Py2vNumber(int(3)), 'minmax_mixed_modulo.py:6')).str())
}

type Py2vNumber = f64 | int

fn (value Py2vNumber) str() string {
	return match value {
		f64 { py2v_float_text1(value) }
		int { value.str() }
	}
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

fn py2v_numeric_compare_float1(value Py2vNumber, other f64) int {
	if math.is_nan(other) { return 2 }
	if value is f64 {
		if math.is_nan(value) { return 2 }
		return int(value > other) - int(value < other)
	}
	if other >= 9223372036854775808.0 { return -1 }
	if other < -9223372036854775808.0 { return 1 }
	whole := int(other)
	signed := value as int
	if signed != whole { return int(signed > whole) - int(signed < whole) }
	return int(f64(whole) > other) - int(f64(whole) < other)
}

fn py2v_numeric_compare_int1(value Py2vNumber, other int) int {
	if value is int { return int(value > other) - int(value < other) }
	result := py2v_numeric_compare_float1(Py2vNumber(other), value as f64)
	return if result == 2 { 2 } else { -result }
}

fn py2v_numeric_compare1(a Py2vNumber, b Py2vNumber) int {
	return match b {
		f64 { py2v_numeric_compare_float1(a, b) }
		int { py2v_numeric_compare_int1(a, b) }
	}
}

fn py2v_numeric_extreme1(values []Py2vNumber, want int) Py2vNumber {
	mut best := values[0]
	for value in values[1..] {
		if py2v_numeric_compare1(value, best) == want { best = value }
	}
	return best
}

fn (value Py2vNumber) as_float() f64 {
	return match value {
		f64 { value }
		int { f64(value) }
	}
}

fn py2v_float_mod1(a f64, b f64) f64 {
	if b == 0 { panic('float modulo by zero') }
	mut r := math.fmod(a, b)
	if r != 0 {
		if (r < 0) != (b < 0) { r += b }
	} else {
		r = math.copysign(0.0, b)
	}
	return r
}

@[inline]
fn py2v_integer_mod1(a int, b int, _ string) int {
	if b == 0 { panic('ZeroDivisionError: integer modulo by zero') }
	if b == -1 { return 0 }
	r := a % b
	adjust := r != 0 && (r < 0) != (b < 0)
	return if adjust { r + b } else { r }
}

fn py2v_numeric_mod1(a Py2vNumber, b Py2vNumber, site string) Py2vNumber {
	if a is int && b is int { return Py2vNumber(py2v_integer_mod1(a, b, site)) }
	return Py2vNumber(py2v_float_mod1(a.as_float(), b.as_float()))
}

fn py2v_float_floor_div1(a f64, b f64) f64 {
	if b == 0 {
		panic('ZeroDivisionError: division by zero')
	}
	remainder := math.fmod(a, b)
	mut quotient := (a - remainder) / b
	if remainder != 0 && (remainder < 0) != (b < 0) { quotient-- }
	if quotient == 0 { return math.copysign(0.0, a / b) }
	floored := math.floor(quotient)
	return if quotient - floored > 0.5 { floored + 1.0 } else { floored }
}

@[inline]
fn py2v_integer_floor_div1(a int, b int, _ string) int {
	if b == 0 { panic('ZeroDivisionError: integer division or modulo by zero') }
	r := a % b
	adjust := r != 0 && (r < 0) != (b < 0)
	return a / b - int(adjust)
}

fn py2v_numeric_floor_div1(a Py2vNumber, b Py2vNumber, site string) Py2vNumber {
	if a is int && b is int { return Py2vNumber(py2v_integer_floor_div1(a, b, site)) }
	return Py2vNumber(py2v_float_floor_div1(a.as_float(), b.as_float()))
}

fn main() {
	hi(7, 2.5)
	lo(-7, 2.5)
	a := 4
	b := 3.5
	println((py2v_numeric_mod1(py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], 1), Py2vNumber(int(2)), 'minmax_mixed_modulo.py:13')).str() + ' ' + (py2v_numeric_floor_div1(py2v_numeric_extreme1([
		Py2vNumber(a),
		Py2vNumber(b),
	], 1), Py2vNumber(int(2)), 'minmax_mixed_modulo.py:13')).str())
}
