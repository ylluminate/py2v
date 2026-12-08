module main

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

fn main() {
	high := i64(9223372036854775806)
	low := -i64(9223372036854775807)
	one := 1
	println((py2v_integer_add_i641(high, one, 'checked_wide_int_add_sub.py:4', 'addition')).str() + ' ' + (py2v_integer_sub_i641(high, high, 'checked_wide_int_add_sub.py:4', 'subtraction')).str() + ' ' + (py2v_integer_sub_i641(low, one, 'checked_wide_int_add_sub.py:4', 'subtraction')).str() + ' ' + (py2v_integer_add_i641(low, high, 'checked_wide_int_add_sub.py:4', 'addition')).str())
	println((py2v_integer_add_i641(high, 1, 'checked_wide_int_add_sub.py:5', 'addition')).str() + ' ' + (py2v_integer_sub_i641(low, 1, 'checked_wide_int_add_sub.py:5', 'subtraction')).str() + ' ' + (py2v_integer_add_i641(one, high, 'checked_wide_int_add_sub.py:5', 'addition')).str() + ' ' + (py2v_integer_add_i641(-1, low, 'checked_wide_int_add_sub.py:5', 'addition')).str())
	mut up := i64(9223372036854775806)
	up = py2v_integer_add_i641(up, 1, 'checked_wide_int_add_sub.py:7', 'addition')
	println(up)
	mut down := -i64(9223372036854775807)
	down = py2v_integer_sub_i641(down, one, 'checked_wide_int_add_sub.py:10', 'subtraction')
	println(down)
	mut step := i64(9223372036854775805)
	for _ in int(0) .. int(2) {
		step = py2v_integer_add_i641(step, one, 'checked_wide_int_add_sub.py:14', 'addition')
	}
	println(step)
}
