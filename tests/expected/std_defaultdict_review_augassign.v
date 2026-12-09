module main

import datatypes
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
	println((q.len).str() + ' ' + (py2v_defaultdict_map_string_int1(mut q, 'x')).str())
	println((a.len).str() + ' ' + (py2v_defaultdict_map_string_int1(mut a, 'y')).str())
	println((py2v_defaultdict_map_string_string1(mut s, 'z')).str() + ' ' + (py2v_float_text1(py2v_defaultdict_map_string_f641(mut f, 'w'))).str())
}

fn py2v_defaultdict_map_string_int1(mut values map[string]int, key string) int {
	if key !in values {
		values[key] = 0
	}
	return values[key] or { 0 }
}

fn py2v_defaultdict_map_string_string1(mut values map[string]string, key string) string {
	if key !in values {
		values[key] = ''
	}
	return values[key] or { '' }
}

fn py2v_defaultdict_map_string_f641(mut values map[string]f64, key string) f64 {
	if key !in values {
		values[key] = 0.0
	}
	return values[key] or { 0.0 }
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
