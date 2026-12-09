module main

// TODO(py2v): no V equivalent for import string
// Provide one in python_to_v_import (types.v) or port the module.

pub struct Alphabet {
}

fn (self Alphabet) capitals() string {
	return 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'
}

fn pick(alphabet string) string {
	return py2v_string_index1(alphabet, 0, none) or { panic(err) }
}

fn show(digits string) string {
	return digits + '!'
}

fn local() string {
	return py2v_string_index1('!\"#$%&\'()*+,-./:;<=>?@[\\]^_`{|}~', 0, none) or { panic(err) }
}

fn main_func() {
	inner := fn () string {
		return '0123456789'
	}
	println((Alphabet{}.capitals()).str() + ' ' + (inner()).str())
	println((pick('abcdefghijklmnopqrstuvwxyz')).str() + ' ' + (pick('xyz')).str() + ' ' + (show('a')).str() + ' ' + ('0123456789').str() + ' ' + (local()).str())
}

fn py2v_string_index1(value string, index i64, index_error ?IError) !string {
	chars := value.runes()
	offset := if index < 0 { i64(chars.len) + index } else { index }
	if offset < 0 || offset >= i64(chars.len) {
		return index_error or { error('IndexError: string index out of range') }
	}
	return chars[int(offset)].str()
}

fn main() {
	main_func()
}
