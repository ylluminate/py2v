module main

import strconv

fn pick(name string, items []int, n int, f f64, m map[string]int) {
	println(if name != '' { name } else { 'default' })
	println(if items.len > 0 { items } else { [7] })
	println(if n != 0 { n } else { 5 })
	println(if f != 0.0 { f } else { 2.5 })
	println(if m.len > 0 {
		m
	} else {
		({
			'z': 1
		})
	})
	println(if name != '' { 'has' } else { name })
	println(if n != 0 { 9 } else { n })
	println(if items.len > 0 { [1, 2] } else { items })
	println(if f != 0.0 { 0.5 } else { f })
	if !(items.len > 0) {
		println('no items')
	}
	if !(name != '') {
		println('no name')
	}
	if !(m.len > 0) {
		println('no map')
	}
	if n != 0 {
		println('n')
	}
	if !(f != 0.0) {
		println('no f')
	}
}

fn fallback(items []int, names map[string]string) {
	println(if items.len > 0 { items } else { []int{} })
	println(if names.len > 0 { names } else { map[string]string{} })
}

fn make_list(n int) []int {
	return [1].repeat(n)
}

fn make_map(n int) map[string]int {
	mut table := map[string]int{}
	if n != 0 {
		table['k'] = 1
	}
	return table
}

fn make_float(n int) f64 {
	return f64(n) / 2
}

fn make_int(n int) int {
	return py2v_integer_mul1(n, 2, 'truthy_choice_types.py:44', 'multiplication')
}

fn make_str(n int) string {
	return 'ab'.repeat(n)
}

fn computed() {
	spare_map := map[string]int{
		'none': 0
	}
	for n in [0, 1] {
		println((fn (py2v_o0 []int, py2v_o1 []int) []int {
			return if py2v_o0.len > 0 { py2v_o0 } else { py2v_o1 }
		}(make_list(n), [9])))
		println((fn (py2v_o0 map[string]int, py2v_o1 map[string]int) map[string]int {
			return if py2v_o0.len > 0 { py2v_o0 } else { py2v_o1 }
		}(make_map(n), spare_map)))
		println(py2v_float_text1((fn (py2v_o0 f64, py2v_o1 f64) f64 {
			return if py2v_o0 != 0.0 { py2v_o0 } else { py2v_o1 }
		}(make_float(n), 7.5))))
		println((fn (py2v_o0 int, py2v_o1 int) int {
			return if py2v_o0 != 0 { py2v_o0 } else { py2v_o1 }
		}(make_int(n), 3)))
		println((fn (py2v_o0 string, py2v_o1 string) string {
			return if py2v_o0 != '' { py2v_o0 } else { py2v_o1 }
		}(make_str(n), 'empty')))
		println((fn (py2v_o0 string, py2v_o1 string) string {
			return if py2v_o0 != '' { py2v_o1 } else { py2v_o0 }
		}(make_str(n), 'full')))
		println((fn (py2v_o0 int, py2v_o1 int) int {
			return if py2v_o0 != 0 { py2v_o1 } else { py2v_o0 }
		}(make_int(n), 4)))
		println((fn (py2v_o0 []int, py2v_o1 []int) []int {
			return if py2v_o0.len > 0 { py2v_o1 } else { py2v_o0 }
		}(make_list(n), [5, 6])))
	}
	name := ''
	println(if name != '' { name } else { make_str(2) })
	println(if name != '' { make_str(2) } else { name })
}

fn main_func() {
	pick('', [], 0, 0.0, map[string]int{
		'k': 0
	})
	pick('x', [1], 3, 1.5, map[string]int{
		'a': 2
	})
	no_names := map[string]string{}
	fallback([], no_names)
	fallback([4], map[string]string{
		'a': 'b'
	})
	mut count := 3
	for count != 0 {
		count -= 1
	}
	println(count)
	first := ''
	second := 'second'
	third := 'third'
	println(if first != '' {
		first
	} else {
		if second != '' { second } else { third }
	})
	println(if first != '' { first } else { third })
	println(if second != '' {
		if third != '' { first } else { third }
	} else {
		second
	})
	println(if second != '' { third } else { second })
	computed()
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
