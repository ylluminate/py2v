module main

import strconv

type Word = u64

const mask = u64(18446744073709551615)

fn show(n int) {
	println('${n} ${py2v_hex1(i64(n))} ${py2v_oct1(i64(n))}')
}

fn show_word(value u64) {
	println(('0x' + value.hex()).str() + ' ' + ('0o' + strconv.format_uint(value, 8)).str())
}

fn custom_oct(n int) string {
	oct := fn (value int) string {
		return 'octal ' + value.str()
	}
	return oct(n)
}

fn main_func() {
	for n in [0, 1, 7, 8, 15, 16, 255, -1, -8, -42, -255] {
		show(n)
	}
	println('${py2v_hex1(i64(true))} ${py2v_oct1(i64(true))} ${py2v_hex1(i64(false))} ${py2v_oct1(i64(false))}')
	big := -(int(4611686018427387904))
	println('${py2v_hex1(i64(big))} ${py2v_oct1(i64(big))}')
	println('${py2v_hex1(i64(-big))} ${py2v_oct1(i64(-big))}')
	println('${py2v_hex1(i64(int(-9223372036854775808)))} ${py2v_oct1(i64(int(-9223372036854775808)))}')
	show_word(mask)
	text := py2v_hex1(i64(48879))
	println('${text.to_upper()} ${py2v_oct1(i64(64)).len}')
	println(custom_oct(9))
}

fn py2v_hex1(n i64) string {
	if n < 0 {
		return '-0x' + strconv.format_uint(u64(0) - u64(n), 16)
	}
	return '0x' + strconv.format_uint(u64(n), 16)
}

fn py2v_oct1(n i64) string {
	if n < 0 {
		return '-0o' + strconv.format_uint(u64(0) - u64(n), 8)
	}
	return '0o' + strconv.format_uint(u64(n), 8)
}

fn main() {
	main_func()
}
