module main

fn side(mut log []string, tag string, value string) string {
	log << tag
	return value
}

fn count_of(mut log []string, tag string, value int) int {
	log << tag
	return value
}

fn main_func() {
	mut log := []string{}
	println((fn (py2v_o0 string, py2v_o1 string) string {
		return if py2v_o0 != '' { py2v_o0 } else { py2v_o1 }
	}(side(mut log, 'a', ''), 'fallback')).str() + ' ' + log.str())
	println((fn (py2v_o0 string, py2v_o1 string) string {
		return if py2v_o0 != '' { py2v_o0 } else { py2v_o1 }
	}(side(mut log, 'b', 'kept'), 'fallback')).str() + ' ' + log.str())
	println((fn (py2v_o0 string, py2v_o1 string) string {
		return if py2v_o0 != '' { py2v_o1 } else { py2v_o0 }
	}(side(mut log, 'c', ''), 'tail')).str() + ' ' + log.str())
	println((fn (py2v_o0 string, py2v_o1 string) string {
		return if py2v_o0 != '' { py2v_o1 } else { py2v_o0 }
	}(side(mut log, 'd', 'x'), 'tail')).str() + ' ' + log.str())
	spare := 'spare'
	println((fn (py2v_o0 string, py2v_o1 string, py2v_o2 string) string {
		return if py2v_o0 != '' {
			py2v_o0
		} else {
			if py2v_o1 != '' { py2v_o1 } else { py2v_o2 }
		}
	}(side(mut log, 'e', ''), spare, 'last')).str() + ' ' + log.str())
	println((fn (py2v_o0 int, py2v_o1 int) int {
		return if py2v_o0 != 0 { py2v_o0 } else { py2v_o1 }
	}(count_of(mut log, 'n', 0), 8)).str() + ' ' + (fn (py2v_o0 int, py2v_o1 int) int {
		return if py2v_o0 != 0 { py2v_o0 } else { py2v_o1 }
	}(count_of(mut log, 'm', 4), 8)).str())
	println((fn (py2v_o0 int, py2v_o1 int) int {
		return if py2v_o0 != 0 { py2v_o1 } else { py2v_o0 }
	}(count_of(mut log, 'p', 6), 1)))
	println(log)
	table := map[string]string{
		'a': 'b'
		'e': ''
	}
	println((fn (py2v_o0 string, py2v_o1 string) string {
		return if py2v_o0 != '' { py2v_o0 } else { py2v_o1 }
	}(table['q'] or { '' }, 'zero')))
	println((fn (py2v_o0 string, py2v_o1 string) string {
		return if py2v_o0 != '' { py2v_o0 } else { py2v_o1 }
	}(table['a'] or { '' }, 'zero')))
	println((fn (py2v_o0 string, py2v_o1 string) string {
		return if py2v_o0 != '' { py2v_o0 } else { py2v_o1 }
	}(table['e'] or { '' }, 'zero')))
	minus := -1
	numbers := map[string]int{
		'a': 5
		'z': 0
	}
	println((fn (py2v_o0 int, py2v_o1 int) int {
		return if py2v_o0 != 0 { py2v_o0 } else { py2v_o1 }
	}(numbers['q'] or { 0 }, minus)))
	println((fn (py2v_o0 int, py2v_o1 int) int {
		return if py2v_o0 != 0 { py2v_o0 } else { py2v_o1 }
	}(numbers['a'] or { 0 }, minus)))
	println((fn (py2v_o0 int, py2v_o1 int) int {
		return if py2v_o0 != 0 { py2v_o0 } else { py2v_o1 }
	}(numbers['z'] or { 0 }, minus)))
	text := '   '
	println((fn (py2v_o0 string) int {
		return if py2v_o0 != '' {
			(py2v_int_base1(py2v_o0, 10, 'truthy_choice_calls.py:32') or { panic('ValueError: ' + err.msg()) })
		} else {
			0
		}
	}(text.trim_space())))
	padded := ' 12 '
	println((fn (py2v_o0 string) int {
		return if py2v_o0 != '' {
			(py2v_int_base1(py2v_o0, 10, 'truthy_choice_calls.py:34') or { panic('ValueError: ' + err.msg()) })
		} else {
			0
		}
	}(padded.trim_space())))
	println((fn (py2v_o0 string) int {
		return if py2v_o0 != '' {
			(py2v_int_base1(py2v_o0, 10, 'truthy_choice_calls.py:35') or { panic('ValueError: ' + err.msg()) })
		} else {
			5
		}
	}(side(mut log, 'f', ''))))
	println((fn (py2v_o0 string) int {
		return if py2v_o0 != '' {
			(py2v_int_base1(py2v_o0, 10, 'truthy_choice_calls.py:36') or { panic('ValueError: ' + err.msg()) })
		} else {
			5
		}
	}(side(mut log, 'g', '41'))))
}

@[noreturn]
fn py2v_integer_overflow1(site string, operation string) {
	flush_stdout()
	eprintln('py2v_integer_overflow: ${site}: ${operation} exceeds the V int range')
	exit(1)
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

fn main() {
	main_func()
}
