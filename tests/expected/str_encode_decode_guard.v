module main

import math
import strings

pub struct Codec {
pub mut:
	tag string
}

fn (mut self Codec) init(tag string) {
	self.tag = tag
}

fn (self Codec) encode(text string) string {
	return self.tag + text
}

fn (self Codec) decode(raw string) string {
	return py2v_slice_step1(raw.runes(), self.tag.len_utf8(), ?int(none), 1).string()
}

pub fn py2v_new_codec(tag string) Codec {
	mut py2v_instance := Codec{}
	py2v_instance.init(tag)
	return py2v_instance
}

fn roundtrip(s string) string {
	data := s.bytes()
	return data.bytestr()
}

fn main_func() {
	s := 'hello'
	b := s.bytes()
	println(py2v_bytes_text1(b))
	println(b.bytestr())
	println([u8(0x68), 0x69].bytestr())
	println(py2v_bytes_text1('hi'.bytes()))
	println(roundtrip('abc'))
	codec := py2v_new_codec('x:')
	secret := codec.encode('abc')
	println(secret)
	println(codec.decode(secret))
	println(b.len)
}

fn py2v_slice_step1[T](values []T, lower ?int, upper ?int, step int) []T {
	if step == 0 {
		panic('ValueError: slice step cannot be zero')
	}
	n := values.len
	min_index := if step < 0 { -1 } else { 0 }
	max_index := if step < 0 { n - 1 } else { n }
	mut start := if step < 0 { max_index } else { min_index }
	mut stop := if step < 0 { min_index } else { max_index }
	if bound := lower {
		offset := if bound < 0 { bound + n } else { bound }
		start = if offset < min_index {
			min_index
		} else if offset > max_index {
			max_index
		} else {
			offset
		}
	}
	if bound := upper {
		offset := if bound < 0 { bound + n } else { bound }
		stop = if offset < min_index {
			min_index
		} else if offset > max_index {
			max_index
		} else {
			offset
		}
	}
	mut result := []T{}
	for index := start; if step < 0 { index > stop } else { index < stop }; index += step {
		result << values[index]
		if (step < 0 && step <= stop - index) || (step > 0 && step >= stop - index) {
			break
		}
	}
	return result
}

fn py2v_bytes_text1(value []u8) string {
	quote := if u8(39) in value && u8(34) !in value { u8(34) } else { u8(39) }
	mut text := strings.new_builder(value.len + 3)
	text.write_u8(98)
	text.write_u8(quote)
	for byte_value in value {
		if byte_value == quote || byte_value == 92 {
			text.write_u8(92)
			text.write_u8(byte_value)
			continue
		}
		match byte_value {
			9 { text.write_string('\\t') }
			10 { text.write_string('\\n') }
			13 { text.write_string('\\r') }
			32...126 { text.write_u8(byte_value) }
			else { text.write_string('\\x' + '${byte_value:02x}') }
		}
	}
	text.write_u8(quote)
	return text.str()
}

fn main() {
	main_func()
}
