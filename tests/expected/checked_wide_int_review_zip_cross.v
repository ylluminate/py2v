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

fn main() {
	xs := [i64(9223372036854775807), 5]
	ys := [1, 2]
	py2v_zip_first1 := xs
	py2v_zip_second2 := ys
	py2v_zip_len3 := if py2v_zip_first1.len < py2v_zip_second2.len {
		py2v_zip_first1.len
	} else {
		py2v_zip_second2.len
	}
	for py2v_zip_index4 in 0 .. py2v_zip_len3 {
		x := py2v_zip_first1[py2v_zip_index4]
		y := py2v_zip_second2[py2v_zip_index4]
		println(py2v_integer_add_i641(x, y, 'checked_wide_int_review_zip_cross.py:4', 'addition'))
	}
}
