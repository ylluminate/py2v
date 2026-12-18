module main

import math.bits as py2v_math_bits1

// Bits - A user type whose methods share their names with the int methods.
pub struct Bits {
pub mut:
	v int
}

fn (mut self Bits) init(v_ int) {
	self.v = v_
}

fn (self Bits) bit_length() int {
	return py2v_integer_mul1(self.v, 10, 'int_bit_length_count.py:8', 'multiplication')
}

fn (self Bits) bit_count() int {
	return py2v_bit_count1(self.v) + 100
}

pub fn py2v_new_bits(v_ int) Bits {
	mut py2v_instance := Bits{}
	py2v_instance.init(v_)
	return py2v_instance
}

fn measure(n int) string {
	return '${n} ${py2v_bit_length1(n)} ${py2v_bit_count1(n)}'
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

fn py2v_bit_count1[T](value T) int {
	$if T is bool {
		return if value { 1 } else { 0 }
	} $else $if T is int || T is i64 {
		x := i64(value)
		magnitude := if x < 0 { u64(-(x + 1)) + 1 } else { u64(x) }
		return py2v_math_bits1.ones_count_64(magnitude)
	} $else {
		$compile_error('py2v_unsupported_bit_count: native signed integer required')
	}
}

fn py2v_bit_length1[T](value T) int {
	$if T is bool {
		return if value { 1 } else { 0 }
	} $else $if T is int || T is i64 {
		x := i64(value)
		magnitude := if x < 0 { u64(-(x + 1)) + 1 } else { u64(x) }
		return py2v_math_bits1.len_64(magnitude)
	} $else {
		$compile_error('py2v_unsupported_bit_length: native signed integer required')
	}
}

@[inline]
fn py2v_integer_add1(a int, b int, site string, operation string) int {
	max := int(9223372036854775807)
	min := -max - 1
	if (b > 0 && a > max - b) || (b < 0 && a < min - b) { py2v_integer_overflow1(site, operation) }
	return a + b
}

fn main() {
	values := [0, 1, 2, 3, 7, 8, 42, 255, -1, -2, -7, -42, -256, -(int(1152921504606846976))]
	mut total := 0
	for n in values {
		println(measure(n))
		py2v_old1 := total
		py2v_aug_result2 := py2v_integer_add1(py2v_old1, int(py2v_bit_length1(n) + py2v_bit_count1(n)), 'int_bit_length_count.py:22', 'addition')
		total = py2v_aug_result2
	}
	println('total ${total}')
	println('${py2v_bit_length1(-42)} ${py2v_bit_count1(-7)} ${py2v_bit_count1(255)}')
	println('${py2v_bit_length1(true)} ${py2v_bit_count1(true)} ${py2v_bit_length1(false)} ${py2v_bit_count1(false)}')
	flag := values.len > 3
	println('${py2v_bit_length1(flag)} ${py2v_bit_count1(flag)}')
	b := py2v_new_bits(7)
	println('${b.bit_length()} ${b.bit_count()} ${py2v_bit_length1(b.v)}')
}
