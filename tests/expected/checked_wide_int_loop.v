module main

fn climb(steps int) {
	mut value := -i64(9223372036854775800)
	py2v_range_stop1 := int(steps)
	for _ in int(0) .. py2v_range_stop1 {
		value = py2v_integer_sub_i641(value, 1, 'checked_wide_int_loop.py:10', 'subtraction')
	}
	println(value)
}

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
	mut total := i64(9223372036854775800)
	for _ in int(0) .. int(7) {
		total = py2v_integer_add_i641(total, 1, 'checked_wide_int_loop.py:3', 'addition')
	}
	println(total)
	climb(8)
	sizes := [i64(3000000000), i64(4000000000)]
	mut running := i64(5000000000)
	for size in sizes {
		running = py2v_integer_add_i641(running, py2v_integer_mul_i641(size, 2, 'checked_wide_int_loop.py:18', 'multiplication'), 'checked_wide_int_loop.py:18', 'addition')
		println((py2v_integer_mul_i641(size, 1000000000, 'checked_wide_int_loop.py:19', 'multiplication')).str() + ' ' + (py2v_integer_sub_i641(0, size, 'checked_wide_int_loop.py:19', 'negation')).str() + ' ' + (py2v_integer_add_i641(sizes[0], size, 'checked_wide_int_loop.py:19', 'addition')).str())
	}
	println(running)
}
