module main

import datatypes
import pyrt
import strconv

fn main_func() {
	mut q := map[string]int{}
	mut a := map[string]int{}
	mut s := map[string]string{}
	mut f := map[string]f64{}
	q['x'] += 2
	q['x'] += 3
	a['y'] += 1
	s['z'] += 'ab'
	f['w'] += 0.5
	println((q.len).str() + ' ' + (pyrt.defaultdict_get_int(mut q, 'x')).str())
	println((a.len).str() + ' ' + (pyrt.defaultdict_get_int(mut a, 'y')).str())
	println((pyrt.defaultdict_get_string(mut s, 'z')).str() + ' ' + (py2v_float_text1(pyrt.defaultdict_get_float(mut f, 'w'))).str())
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
	main_func()
}
