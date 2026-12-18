module main

import arrays

fn checkouts(limit int) int {
	singles := arrays.append[int]([]int{len: 21 - 1, init: index + 1}.clone(), [25])
	doubles := arrays.append[int]([]int{len: 21 - 1, init: index + 1}.map(py2v_integer_mul1(2, it, 'starred_list_display.py:6', 'multiplication')), [50])
	mut count := 0
	for single in singles {
		for double in doubles {
			if single + double < limit {
				count = py2v_integer_add1(count, 1, 'starred_list_display.py:11', 'addition')
			}
		}
	}
	return count
}

fn framed(xs []int, ys []int) []int {
	return arrays.flatten[int]([[0], xs, ys, [9]])
}

fn quoted(words []string) []string {
	return arrays.flatten[string]([['a'], words, ['z']])
}

fn nested(rows []int) []int {
	inner := arrays.append[int](rows, [rows.len])
	return arrays.append[int](inner, rows.map(py2v_integer_mul1(it, 10, 'starred_list_display.py:25', 'multiplication')))
}

@[noreturn]
fn py2v_integer_overflow1(site string, operation string) {
	flush_stdout()
	eprintln('py2v_integer_overflow: ${site}: ${operation} exceeds the V int range')
	exit(1)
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
fn py2v_integer_add1(a int, b int, site string, operation string) int {
	max := int(9223372036854775807)
	min := -max - 1
	if (b > 0 && a > max - b) || (b < 0 && a < min - b) { py2v_integer_overflow1(site, operation) }
	return a + b
}

fn main() {
	xs := [1, 2, 3]
	ys := [4]
	empty := []int{}
	println(arrays.append[int]([]int{len: 6 - 1, init: index + 1}.clone(), [25]))
	println('${framed(xs, ys)} ${framed(empty, empty)}')
	mut base := [1, 2, 3]
	mut copied := base.clone()
	base << 7
	copied[0] = 100
	println('${copied} ${base}')
	println('${arrays.append[int](empty, [1])} ${empty.clone()}')
	println([(quoted(['m', 'n'])).str(), (quoted([])).str()].join(' '))
	println(nested([5, 6]))
	println(checkouts(30))
}
