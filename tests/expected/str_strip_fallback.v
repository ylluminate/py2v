module main

import math

pub struct Trimmer {
pub mut:
	text string
}

fn (mut self Trimmer) init(text string) {
	self.text = text
}

fn (self Trimmer) strip() string {
	return '<' + self.text + '>'
}

fn (self Trimmer) lstrip(n int) string {
	return py2v_slice_step1(self.text.runes(), n, ?int(none), 1).string()
}

fn (self Trimmer) rstrip(a int, b int) string {
	return py2v_slice_step1(self.text.runes(), ?int(none), self.text.len_utf8() - a - b, 1).string()
}

pub fn py2v_new_trimmer(text string) Trimmer {
	mut py2v_instance := Trimmer{}
	py2v_instance.init(text)
	return py2v_instance
}

fn show(label string, value string) {
	println(label + '=[' + value + ']')
}

fn clean(n int) string {
	return (if n > 0 { ' ${n} ' } else { ' yo ' }).trim(' \t\n\r\u000b\u000c\u001c\u001d\u001e\u001f\u0085\u00a0\u1680\u2000\u2001\u2002\u2003\u2004\u2005\u2006\u2007\u2008\u2009\u200a\u2028\u2029\u202f\u205f\u3000')
}

fn cut(text ?string, flag bool) string {
	if text == none {
		return 'none'
	}
	first := (if flag { ' ${text.len_utf8()} ' } else { text }).trim(' \t\n\r\u000b\u000c\u001c\u001d\u001e\u001f\u0085\u00a0\u1680\u2000\u2001\u2002\u2003\u2004\u2005\u2006\u2007\u2008\u2009\u200a\u2028\u2029\u202f\u205f\u3000')
	return first + (if flag { text } else { ' y ' }).trim_right(' \t\n\r\u000b\u000c\u001c\u001d\u001e\u001f\u0085\u00a0\u1680\u2000\u2001\u2002\u2003\u2004\u2005\u2006\u2007\u2008\u2009\u200a\u2028\u2029\u202f\u205f\u3000')
}

fn main_func() {
	println('${clean(1)} ${clean(0)}')
	println([cut(' a ', true), cut(' a ', false), cut(none, true)])
	s := '\t\n\x0b\x0c\r xyhello worldyx \r\x0c\x0b\n\t'
	show('strip', s.trim(' \t\n\r\u000b\u000c\u001c\u001d\u001e\u001f\u0085\u00a0\u1680\u2000\u2001\u2002\u2003\u2004\u2005\u2006\u2007\u2008\u2009\u200a\u2028\u2029\u202f\u205f\u3000'))
	show('lstrip', s.trim_left(' \t\n\r\u000b\u000c\u001c\u001d\u001e\u001f\u0085\u00a0\u1680\u2000\u2001\u2002\u2003\u2004\u2005\u2006\u2007\u2008\u2009\u200a\u2028\u2029\u202f\u205f\u3000'))
	show('rstrip', s.trim_right(' \t\n\r\u000b\u000c\u001c\u001d\u001e\u001f\u0085\u00a0\u1680\u2000\u2001\u2002\u2003\u2004\u2005\u2006\u2007\u2008\u2009\u200a\u2028\u2029\u202f\u205f\u3000'))
	show('strip_none', s.trim(' \t\n\r\u000b\u000c\u001c\u001d\u001e\u001f\u0085\u00a0\u1680\u2000\u2001\u2002\u2003\u2004\u2005\u2006\u2007\u2008\u2009\u200a\u2028\u2029\u202f\u205f\u3000'))
	t := s.trim(' \t\n\r\u000b\u000c\u001c\u001d\u001e\u001f\u0085\u00a0\u1680\u2000\u2001\u2002\u2003\u2004\u2005\u2006\u2007\u2008\u2009\u200a\u2028\u2029\u202f\u205f\u3000')
	show('strip_xy', t.trim('xy'))
	show('lstrip_0', '000120'.trim_left('0'))
	show('rstrip_slash', 'a/b///'.trim_right('/'))
	show('utf8', 'ééxêé'.trim('é'))
	show('utf8_left', '→→a→'.trim_left('→'))
	show('fstring', '  ${t}\n'.trim(' \t\n\r\u000b\u000c\u001c\u001d\u001e\u001f\u0085\u00a0\u1680\u2000\u2001\u2002\u2003\u2004\u2005\u2006\u2007\u2008\u2009\u200a\u2028\u2029\u202f\u205f\u3000'))
	tr := py2v_new_trimmer('abcdef')
	show('user_strip', tr.strip())
	show('user_lstrip', tr.lstrip(2))
	show('user_rstrip', tr.rstrip(1, 2))
	println(if int(math.floor(f64(2.5))) == 2 { 'True' } else { 'False' })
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

fn main() {
	main_func()
}
