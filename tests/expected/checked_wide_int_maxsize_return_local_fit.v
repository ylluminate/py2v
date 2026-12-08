module main

import os
import arrays

fn shortest_run(target int, numbers []int) int {
	mut left := 0
	mut right := 0
	mut total := 0
	mut best := i64(9223372036854775807)
	for right < numbers.len {
		py2v_old1 := total
		py2v_aug_result2 := py2v_integer_add1(py2v_old1, numbers[right], 'checked_wide_int_maxsize_return_local_fit.py:8', 'addition')
		total = py2v_aug_result2
		for total >= target && left <= right {
			best = arrays.min([best, right - left + 1]) or { panic('!') }
			py2v_old3 := total
			py2v_aug_result4 := py2v_old3 - numbers[left]
			total = py2v_aug_result4
			left = py2v_integer_add1(left, 1, 'checked_wide_int_maxsize_return_local_fit.py:12', 'addition')
		}
		right = py2v_integer_add1(right, 1, 'checked_wide_int_maxsize_return_local_fit.py:13', 'addition')
	}
	return if best == i64(9223372036854775807) { 0 } else { best }
}

fn largest_product(digits string) int {
	mut largest := py2v_integer_sub_i641(py2v_integer_sub_i641(0, i64(9223372036854775807), 'checked_wide_int_maxsize_return_local_fit.py:18', 'negation'), 1, 'checked_wide_int_maxsize_return_local_fit.py:18', 'subtraction')
	py2v_range_stop5 := int(digits.len_utf8() - 1)
	for i in int(0) .. py2v_range_stop5 {
		product := py2v_integer_mul1((py2v_int_base1((py2v_string_index1(digits, i, none) or { panic(err) }), 10, 'checked_wide_int_maxsize_return_local_fit.py:20') or { panic('ValueError: ' + err.msg()) }), (py2v_int_base1((py2v_string_index1(digits, i + 1, none) or { panic(err) }), 10, 'checked_wide_int_maxsize_return_local_fit.py:20') or { panic('ValueError: ' + err.msg()) }), 'checked_wide_int_maxsize_return_local_fit.py:20', 'multiplication')
		if product > largest {
			largest = product
		}
	}
	return largest
}

fn spare(digits string) int {
	return py2v_integer_add_i641(largest_product(digits), 1, 'checked_wide_int_maxsize_return_local_fit.py:27', 'addition')
}

@[noreturn]
fn py2v_integer_overflow1(site string, operation string) {
	flush_stdout()
	eprintln('py2v_integer_overflow: ${site}: ${operation} exceeds the V int range')
	exit(1)
}

@[inline]
fn py2v_integer_add1(a int, b int, site string, operation string) int {
	max := int(9223372036854775807)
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

fn py2v_string_index1(value string, index i64, index_error ?IError) !string {
	chars := value.runes()
	offset := if index < 0 { i64(chars.len) + index } else { index }
	if offset < 0 || offset >= i64(chars.len) {
		return index_error or { error('IndexError: string index out of range') }
	}
	return chars[int(offset)].str()
}

fn py2v_int_base1(value string, requested_base int, site string) !int {
	if requested_base != 0 && (requested_base < 2 || requested_base > 36) {
		return error('int() base must be >= 2 and <= 36, or 0')
	}
	mut normalized := []u8{cap: value.len}
	for ch in value.runes() {
		if ch < 128 {
			normalized << u8(ch)
		} else if ch in [0x85, 0xa0, 0x1680, 0x2028, 0x2029, 0x202f, 0x205f, 0x3000] || (ch >= 0x2000 && ch <= 0x200a) {
			normalized << ` `
		} else {
			// Unicode decimal digit groups start at zero and contain ten runes.
			mut digit := u8(`?`)
			for zero in [0x660, 0x6f0, 0x7c0, 0x966, 0x9e6, 0xa66, 0xae6, 0xb66, 0xbe6, 0xc66,
				0xce6, 0xd66, 0xde6, 0xe50, 0xed0, 0xf20, 0x1040, 0x1090, 0x17e0, 0x1810, 0x1946,
				0x19d0, 0x1a80, 0x1a90, 0x1b50, 0x1bb0, 0x1c40, 0x1c50, 0xa620, 0xa8d0, 0xa900,
				0xa9d0, 0xa9f0, 0xaa50, 0xabf0, 0xff10, 0x104a0, 0x10d30, 0x10d40, 0x11066, 0x110f0,
				0x11136, 0x111d0, 0x112f0, 0x11450, 0x114d0, 0x11650, 0x116c0, 0x116d0, 0x116da,
				0x11730, 0x118e0, 0x11950, 0x11bf0, 0x11c50, 0x11d50, 0x11da0, 0x11de0, 0x11f50,
				0x16130, 0x16a60, 0x16ac0, 0x16b50, 0x16d70, 0x1ccf0, 0x1d7ce, 0x1d7d8, 0x1d7e2,
				0x1d7ec, 0x1d7f6, 0x1e140, 0x1e2f0, 0x1e4f0, 0x1e5f1, 0x1e950, 0x1fbf0]! {
				if int(ch) >= zero && int(ch) <= zero + 9 {
					digit = u8(int(ch) - zero) + `0`
					break
				}
			}
			normalized << digit
		}
	}
	text := normalized.bytestr().trim(' \t\n\r\u000b\u000c')
	if text == '' {
		return error('invalid literal for int()')
	}
	negative := text[0] == `-`
	mut start := if negative || text[0] == `+` { 1 } else { 0 }
	mut base := if requested_base == 0 { 10 } else { requested_base }
	mut zero_only := requested_base == 0 && start < text.len && text[start] == `0`
	if start < text.len - 1 && text[start] == `0` {
		prefix_base := match text[start + 1] | 32 {
			`b` { 2 }
			`o` { 8 }
			`x` { 16 }
			else { 0 }
		}
		if prefix_base != 0 && (requested_base == 0 || requested_base == prefix_base) {
			base = prefix_base
			zero_only = false
			start += 2
			if start < text.len && text[start] == `_` {
				start++
			}
		}
	}
	limit := (u64(1) << 63) - u64(!negative)
	mut magnitude := u64(0)
	mut overflow := false
	mut need_digit := true
	radix := u64(base)
	for i in start .. text.len {
		ch := text[i]
		if ch == `_` && !need_digit {
			need_digit = true
			continue
		}
		digit := match ch {
			`0`...`9` { int(ch - `0`) }
			`a`...`z` { int(ch - `a`) + 10 }
			`A`...`Z` { int(ch - `A`) + 10 }
			else { base }
		}
		if digit >= base || (zero_only && digit != 0) {
			return error('invalid literal for int()')
		}
		need_digit = false
		if !overflow {
			overflow = magnitude > (limit - u64(digit)) / radix
			if !overflow {
				magnitude = magnitude * radix + u64(digit)
			}
		}
	}
	if need_digit {
		return error('invalid literal for int()')
	}
	if overflow {
		py2v_integer_overflow1(site, 'integer parsing')
	}
	if magnitude == 0 {
		return 0
	}
	return if negative { -int(magnitude - 1) - 1 } else { int(magnitude) }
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

@[inline]
fn py2v_integer_add_i641(a i64, b i64, site string, operation string) i64 {
	max := i64(9223372036854775807)
	min := -max - 1
	if (b > 0 && a > max - b) || (b < 0 && a < min - b) { py2v_integer_overflow1(site, operation) }
	return a + b
}

fn main() {
	println('${shortest_run(7, [2, 3, 1, 2, 4, 3])} ${shortest_run(70, [2, 3, 1, 2, 4, 3])}')
	println((largest_product('7316')).str() + ' ' + (py2v_integer_add_i641(largest_product('7'), 1, 'checked_wide_int_maxsize_return_local_fit.py:31', 'addition')).str() + ' ' + (spare('7')).str())
	found := largest_product('')
	println(found.str() + ' ' + (py2v_integer_add_i641(found, 2, 'checked_wide_int_maxsize_return_local_fit.py:33', 'addition')).str() + ' ' + ('${py2v_integer_sub_i641(largest_product('98'), 1, 'checked_wide_int_maxsize_return_local_fit.py:33', 'subtraction')}').str())
}
