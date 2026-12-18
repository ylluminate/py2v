module main

import math

pub struct Shout {
pub mut:
	word string
}

fn (mut self Shout) init(word string) {
	self.word = word
}

fn (self Shout) upper() string {
	return self.word + '!'
}

fn (self Shout) lower(k int) string {
	return py2v_slice_step1(self.word.runes(), ?int(none), k, 1).string()
}

pub fn py2v_new_shout(word string) Shout {
	mut py2v_instance := Shout{}
	py2v_instance.init(word)
	return py2v_instance
}

pub struct Repeat {
pub mut:
	word string
}

fn (mut self Repeat) init(word string) {
	self.word = word
}

fn (self Repeat) upper(n int) string {
	return self.word.repeat(n)
}

pub fn py2v_new_repeat(word string) Repeat {
	mut py2v_instance := Repeat{}
	py2v_instance.init(word)
	return py2v_instance
}

fn cases(s string) string {
	return '[' + s.to_upper() + '|' + s.to_lower() + ']'
}

fn label(n int) string {
	return (if n > 0 { 'x${n}' } else { 'yo' }).to_upper()
}

fn loud(text ?string, flag bool) string {
	if text == none {
		return 'none'
	}
	first := (if flag { '${py2v_optional_text1(text)}!' } else { text }).to_upper()
	return first + (if flag { text } else { 'Y' }).to_lower()
}

fn main_func() {
	println('${label(0)} ${label(1)}')
	println([loud('Ab', true), loud('Ab', false), loud(none, true)])
	for text in ['Hello, World', '', 'abc123!?-_', 'MiXeD cAsE', 'café ÉCOLE'] {
		println(cases(text))
	}
	println(int(math.floor(f64(2.5))))
	shout := py2v_new_shout('hey')
	println(shout.upper())
	println(shout.lower(2))
	println(py2v_new_repeat('ab').upper(3))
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

fn py2v_optional_text1[T](value T) string {
	$if T is $option {
		return if v := value { py2v_optional_text1(v) } else { 'None' }
	} $else $if T is $pointer {
		return py2v_optional_text1(*value)
	} $else $if T is $array {
		mut items := []string{cap: value.len}
		for item in value {
			items << py2v_optional_repr1(item)
		}
		return '[' + items.join(', ') + ']'
	} $else $if T is $map {
		mut items := []string{cap: value.len}
		for key, item in value {
			items << py2v_optional_repr1(key) + ': ' + py2v_optional_repr1(item)
		}
		return '{' + items.join(', ') + '}'
	} $else $if T is bool {
		return if value { 'True' } else { 'False' }
	} $else $if T is $float {
		return py2v_float_text1(value)
	} $else $if T is string {
		return value
	} $else {
		$for method in T.methods {
			$if method.name == 'str' {
				return value.str()
			}
		}
		$for method in T.methods {
			$if method.name == 'py2v_dunder_repr' {
				return value.py2v_dunder_repr()
			}
		}
		$if T is $struct {
			flush_stdout()
			eprintln('py2v unsupported: default Python object representation requires runtime identity')
			exit(1)
		}
		return value.str()
	}
}

fn main() {
	main_func()
}
