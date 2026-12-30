module main

import strconv
import math
import arrays

pub struct FloatMeter {
pub mut:
	total f64
}

fn (mut self FloatMeter) init(total f64) {
	self.total = total
}

fn (mut self FloatMeter) bump(a int, b f64) {
	mut py2v_receiver35 := &self
	py2v_old36 := py2v_receiver35.total
	py2v_aug_result37 := py2v_old36 + py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], 1).as_float()
	py2v_receiver35.total = py2v_aug_result37
	mut py2v_receiver38 := &self
	py2v_old39 := py2v_receiver38.total
	py2v_aug_result40 := py2v_float_mod1(f64(py2v_old39), py2v_numeric_extreme1([
		Py2vNumber(2),
		Py2vNumber(1.5),
	], 1).as_float())
	py2v_receiver38.total = py2v_aug_result40
}

pub fn py2v_new_float_meter(total f64) FloatMeter {
	mut py2v_instance := FloatMeter{}
	py2v_instance.init(total)
	return py2v_instance
}

pub struct Crate[T] {
pub mut:
	count int
}

fn (mut self Crate[T]) init(seed T) {
	self.count = seed.str().len_utf8() - seed.str().len_utf8()
}

fn (self Crate[T]) box(v_ T) int {
	return self.count + v_.str().len_utf8()
}

pub fn py2v_new_crate[T](seed T) Crate[T] {
	mut py2v_instance := Crate[T]{}
	py2v_instance.init(seed)
	return py2v_instance
}

fn mark(value int) int {
	println('integer ${value}')
	return value
}

fn fraction(value f64) f64 {
	println('float ${py2v_float_text1(value)}')
	return value
}

fn local_ops(a int, b f64) {
	y := py2v_numeric_negate1(py2v_numeric_extreme1([Py2vNumber(b), Py2vNumber(a)], 1), 'immediate_mixed_number.py:17')
	println((py2v_numeric_negate1(y, 'immediate_mixed_number.py:18')).str() + ' ' + y.str() + ' ' + (py2v_numeric_mod1(y, Py2vNumber(int(3)), 'immediate_mixed_number.py:18')).str() + ' ' + (py2v_numeric_floor_div1(y, Py2vNumber(int(3)), 'immediate_mixed_number.py:18')).str() + ' ' + (py2v_numeric_power1(y, Py2vNumber(int(2)), 'immediate_mixed_number.py:18')).str() + ' ' + (py2v_numeric_power1(Py2vNumber(int(2)), py2v_numeric_extreme1([
		Py2vNumber(b),
		Py2vNumber(a),
	], 1), 'immediate_mixed_number.py:18')).str())
}

fn aug_ops(a int, b f64) {
	mut y := py2v_numeric_extreme1([Py2vNumber(b), Py2vNumber(a)], 1)
	py2v_old1 := y
	py2v_aug_result2 := py2v_numeric_add1(py2v_old1, Py2vNumber(int(1)))
	y = py2v_aug_result2
	println(y)
	py2v_old3 := y
	py2v_aug_result4 := py2v_numeric_mod1(py2v_old3, Py2vNumber(int(3)), 'immediate_mixed_number.py:25')
	y = py2v_aug_result4
	println(y)
	py2v_old5 := y
	py2v_aug_result6 := py2v_numeric_floor_div1(py2v_old5, Py2vNumber(int(2)), 'immediate_mixed_number.py:27')
	y = py2v_aug_result6
	println(y)
	py2v_old7 := y
	py2v_aug_result8 := py2v_numeric_power1(py2v_old7, Py2vNumber(int(2)), 'immediate_mixed_number.py:29')
	y = py2v_aug_result8
	println(y)
}

fn rebind_from_number(a int, b f64) {
	mut y := py2v_numeric_extreme1([Py2vNumber(b), Py2vNumber(a)], 1)
	println(y)
	y = Py2vNumber(int(7))
	println(y)
	y = Py2vNumber(f64(2.5))
	println(y)
}

fn twice(k int) int {
	mod_x := py2v_integer_mul1(k, 2, 'immediate_mixed_number.py:43', 'multiplication')
	return mod_x
}

fn outer_capture(a int, b f64) {
	n := py2v_numeric_extreme1([Py2vNumber(b), Py2vNumber(a)], 1)
	py2v_capture9 := &n
	inner := fn [py2v_capture9] () Py2vNumber {
		return py2v_numeric_negate1((*py2v_capture9), 'immediate_mixed_number.py:51')
	}
	println('${n} ${inner()}')
}

fn outer_shadow(a int, b f64) {
	n := py2v_numeric_extreme1([Py2vNumber(b), Py2vNumber(a)], 1)
	inner := fn () int {
		n := 3
		return -n
	}
	println('${n} ${inner()}')
}

fn outer_for_shadow(a int, b f64) {
	mut n := py2v_numeric_extreme1([Py2vNumber(b), Py2vNumber(a)], 1)
	inner := fn () {
		for i, n in [1, 2] {
			println('${i} ${-n}')
		}
	}
	println(n)
	inner()
}

fn outer_nonlocal(a int, b f64) {
	mut n := py2v_numeric_negate1(py2v_numeric_extreme1([Py2vNumber(b), Py2vNumber(a)], 1), 'immediate_mixed_number.py:78')
	py2v_capture10 := &n
	inc := fn [py2v_capture10] () {
		unsafe {
			py2v_old11 := (*py2v_capture10)
			py2v_aug_result12 := py2v_numeric_add1(py2v_old11, Py2vNumber(int(1)))
			(*py2v_capture10) = py2v_aug_result12
		}
	}
	py2v_capture13 := &n
	reset := fn [py2v_capture13] () {
		unsafe {
			(*py2v_capture13) = Py2vNumber(int(7))
		}
	}
	inc()
	println(n)
	reset()
	println(n)
}

fn aug_side_effect_ops(a int, b f64) {
	mut x := 5.5
	py2v_capture14 := &b
	py2v_capture15 := &x
	touch := fn [py2v_capture14, py2v_capture15] () f64 {
		unsafe {
			(*py2v_capture15) = 100.0
		}
		println('touch')
		return *py2v_capture14
	}
	py2v_old16 := x
	py2v_aug_result17 := py2v_float_mod1(f64(py2v_old16), py2v_numeric_extreme1([
		Py2vNumber(a),
		Py2vNumber(touch()),
	], 1).as_float())
	x = py2v_aug_result17
	println(py2v_float_text1(x))
	x = 5.5
	py2v_old18 := x
	py2v_aug_result19 := py2v_float_floor_div1(f64(py2v_old18), py2v_numeric_extreme1([
		Py2vNumber(a),
		Py2vNumber(touch()),
	], 1).as_float())
	x = py2v_aug_result19
	println(py2v_float_text1(x))
	x = 5.5
	py2v_old20 := x
	py2v_aug_result21 := py2v_old20 + py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(touch())], 1).as_float()
	x = py2v_aug_result21
	println(py2v_float_text1(x))
	py2v_capture22 := &a
	py2v_capture23 := &touch
	py2v_capture24 := &x
	inner_mut := fn [py2v_capture22, py2v_capture23, py2v_capture24] () {
		unsafe {
			(*py2v_capture24) = 5.5
		}
		unsafe {
			py2v_old25 := (*py2v_capture24)
			py2v_aug_result26 := py2v_float_mod1(f64(py2v_old25), py2v_numeric_extreme1([
				Py2vNumber((*py2v_capture22)),
				Py2vNumber((*py2v_capture23)()),
			], 1).as_float())
			(*py2v_capture24) = py2v_aug_result26
		}
		println(py2v_float_text1((*py2v_capture24)))
	}
	inner_mut()
	mut m := py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], 1)
	py2v_capture27 := &m
	touch_num := fn [py2v_capture27] () int {
		unsafe {
			(*py2v_capture27) = py2v_numeric_extreme1([Py2vNumber(100), Py2vNumber(100.0)], 1)
		}
		return 1
	}
	py2v_old28 := m
	py2v_aug_result29 := py2v_numeric_add1(py2v_old28, Py2vNumber(int(touch_num())))
	m = py2v_aug_result29
	println(m)
}

fn aug_kind_only_side_effect() {
	a := 5
	b := 5.0
	mut m := py2v_numeric_extreme1([Py2vNumber(b), Py2vNumber(a)], 1)
	py2v_capture30 := &a
	py2v_capture31 := &b
	py2v_capture32 := &m
	touch_kind := fn [py2v_capture30, py2v_capture31, py2v_capture32] () int {
		println('touch ${(*py2v_capture32)}')
		unsafe {
			(*py2v_capture32) = py2v_numeric_extreme1([Py2vNumber((*py2v_capture30)),
				Py2vNumber((*py2v_capture31))], 1)
		}
		return 2
	}
	py2v_old33 := m
	py2v_aug_result34 := py2v_numeric_floor_div1(py2v_old33, Py2vNumber(int(touch_kind())), 'immediate_mixed_number.py:141')
	m = py2v_aug_result34
	println(m)
}

fn aug_float_targets(a int, b f64) {
	mut levels := [0.5, 1.5]
	mut py2v_container41 := &levels
	py2v_index42 := 0
	py2v_old43 := (*py2v_container41)[if py2v_index42 < 0 {
		py2v_container41.len + py2v_index42
	} else {
		py2v_index42
	}]
	py2v_aug_result44 := py2v_old43 + py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], 1).as_float()
	(*py2v_container41)[if py2v_index42 < 0 {
		py2v_container41.len + py2v_index42
	} else {
		py2v_index42
	}] = py2v_aug_result44
	println(levels)
	mut levels2 := [5.5, 5.5]
	mut py2v_container45 := &levels2
	py2v_index46 := 0
	py2v_old47 := (*py2v_container45)[if py2v_index46 < 0 {
		py2v_container45.len + py2v_index46
	} else {
		py2v_index46
	}]
	py2v_aug_result48 := py2v_float_floor_div1(f64(py2v_old47), py2v_numeric_extreme1([
		Py2vNumber(0),
		Py2vNumber(0.1),
	], 1).as_float())
	(*py2v_container45)[if py2v_index46 < 0 {
		py2v_container45.len + py2v_index46
	} else {
		py2v_index46
	}] = py2v_aug_result48
	mut py2v_container49 := &levels2
	py2v_index50 := 1
	py2v_old51 := (*py2v_container49)[if py2v_index50 < 0 {
		py2v_container49.len + py2v_index50
	} else {
		py2v_index50
	}]
	py2v_aug_result52 := py2v_float_mod1(f64(py2v_old51), py2v_numeric_extreme1([
		Py2vNumber(2),
		Py2vNumber(1.5),
	], 1).as_float())
	(*py2v_container49)[if py2v_index50 < 0 {
		py2v_container49.len + py2v_index50
	} else {
		py2v_index50
	}] = py2v_aug_result52
	println(levels2)
	samples := [1.5, 2.0]
	mut levels3 := [0.5]
	mut py2v_container53 := &levels3
	py2v_index54 := 0
	py2v_old55 := (*py2v_container53)[if py2v_index54 < 0 {
		py2v_container53.len + py2v_index54
	} else {
		py2v_index54
	}]
	py2v_aug_result56 := py2v_old55 + py2v_float_sum_optional1(samples.filter(it < 0.0), 0).as_float()
	(*py2v_container53)[if py2v_index54 < 0 {
		py2v_container53.len + py2v_index54
	} else {
		py2v_index54
	}] = py2v_aug_result56
	println(levels3)
	mut picked := 0
	py2v_capture57 := &picked
	pick := fn [py2v_capture57] () int {
		unsafe {
			(*py2v_capture57) += 1
		}
		return 0
	}
	mut levels4 := [1.5, 2.5]
	mut py2v_container58 := &levels4
	py2v_index59 := pick()
	py2v_old60 := (*py2v_container58)[if py2v_index59 < 0 {
		py2v_container58.len + py2v_index59
	} else {
		py2v_index59
	}]
	py2v_aug_result61 := py2v_old60 + py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], 1).as_float()
	(*py2v_container58)[if py2v_index59 < 0 {
		py2v_container58.len + py2v_index59
	} else {
		py2v_index59
	}] = py2v_aug_result61
	println('${levels4} ${picked}')
	mut meter := py2v_new_float_meter(5.5)
	meter.bump(a, b)
	mut py2v_receiver62 := &meter
	py2v_old63 := py2v_receiver62.total
	py2v_aug_result64 := py2v_old63 + py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], 1).as_float()
	py2v_receiver62.total = py2v_aug_result64
	println(py2v_float_text1(meter.total))
}

fn tuple_unpack_ops(a int, b f64) {
	mut x, mut y := py2v_numeric_negate1(py2v_numeric_extreme1([Py2vNumber(b), Py2vNumber(a)], 1), 'immediate_mixed_number.py:185'), py2v_numeric_negate1(py2v_numeric_extreme1([
		Py2vNumber(b),
		Py2vNumber(a),
	], -1), 'immediate_mixed_number.py:185')
	println((py2v_numeric_negate1(x, 'immediate_mixed_number.py:186')).str() + ' ' + (py2v_numeric_negate1(y, 'immediate_mixed_number.py:186')).str())
	x, y = y, x
	println((py2v_numeric_negate1(x, 'immediate_mixed_number.py:188')).str() + ' ' + (py2v_numeric_negate1(y, 'immediate_mixed_number.py:188')).str())
	lx, ly := py2v_numeric_negate1(py2v_numeric_extreme1([Py2vNumber(b), Py2vNumber(a)], 1), 'immediate_mixed_number.py:189'), py2v_numeric_negate1(py2v_numeric_extreme1([
		Py2vNumber(b),
		Py2vNumber(a),
	], -1), 'immediate_mixed_number.py:189')
	println((py2v_numeric_negate1(lx, 'immediate_mixed_number.py:190')).str() + ' ' + (py2v_numeric_negate1(ly, 'immediate_mixed_number.py:190')).str())
	tx, ty := py2v_numeric_negate1(py2v_numeric_extreme1([Py2vNumber(b), Py2vNumber(a)], 1), 'immediate_mixed_number.py:191'), py2v_numeric_negate1(py2v_numeric_extreme1([
		Py2vNumber(b),
		Py2vNumber(a),
	], -1), 'immediate_mixed_number.py:191')
	println((py2v_numeric_negate1(tx, 'immediate_mixed_number.py:192')).str() + ' ' + (py2v_numeric_negate1(ty, 'immediate_mixed_number.py:192')).str())
	single := py2v_numeric_negate1(py2v_numeric_extreme1([Py2vNumber(b), Py2vNumber(a)], 1), 'immediate_mixed_number.py:193')
	println(py2v_numeric_negate1(single, 'immediate_mixed_number.py:194'))
}

fn closure_arith_ops(a int, b f64) {
	py2v_capture65 := &a
	py2v_capture66 := &b
	inner := fn [py2v_capture65, py2v_capture66] () Py2vNumber {
		return py2v_numeric_negate1(py2v_numeric_extreme1([
			Py2vNumber((*py2v_capture66)),
			Py2vNumber((*py2v_capture65)),
		], 1), 'immediate_mixed_number.py:199')
	}
	println((py2v_numeric_negate1(inner(), 'immediate_mixed_number.py:201')).str() + ' ' + (py2v_numeric_mod1(inner(), Py2vNumber(int(3)), 'immediate_mixed_number.py:201')).str() + ' ' + (py2v_numeric_floor_div1(inner(), Py2vNumber(int(2)), 'immediate_mixed_number.py:201')).str())
}

fn outer_match_walrus_shadow(a int, b f64) {
	n := py2v_numeric_extreme1([Py2vNumber(b), Py2vNumber(a)], 1)
	inner_match := fn (v_ int) {
		if v_ == 0 {
			println(0)
		} else {
			n := v_
			println(-n)
		}
	}
	inner_walrus := fn () {
		n := 5
		if n > 0 {
			println(-n)
		}
	}
	inner_walrus_ret := fn () int {
		n := 5
		if n > 0 {
			return -n
		}
		return 0
	}
	inner_comp_filter := fn () {
		println((fn () []int {
			mut result := []int{}
			for v_ in [1, 2, 3] {
				n := v_
				if n > 1 {
					result << v_
				}
			}
			return result
		})())
	}
	inner_comp_elt := fn () {
		println((fn () []int {
			mut result := []int{}
			for v_ in [1, 2] {
				n := v_
				result << -n
			}
			return result
		})())
	}
	println('${n} ${inner_walrus_ret()}')
	inner_match(5)
	inner_walrus()
	inner_comp_filter()
	inner_comp_elt()
}

fn tuple_unpack_list_ops(a int, b f64) {
	xs, n := []int{len: 2, init: index}.map(py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], 1)), 3
	values, m := [0, 2].map(if it == 0 {
		Py2vNumber(int(0))
	} else {
		Py2vNumber(f64(py2v_true_div1(8, it)))
	}), 3
	mut py2v_assignment67 := py2v_numeric_negate1(py2v_numeric_extreme1([
		Py2vNumber(b),
		Py2vNumber(mark(a)),
	], 1), 'immediate_mixed_number.py:249')
	x := py2v_assignment67
	y := py2v_assignment67
	py2v_unpack_elt68 := py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], 1)
	py2v_unpack_elt69 := py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], -1)
	u := py2v_unpack_elt68
	v_ := py2v_unpack_elt69
	p := py2v_unpack_elt68
	q := py2v_unpack_elt69
	py2v_unpack_elt70 := py2v_numeric_negate1(py2v_numeric_extreme1([Py2vNumber(b),
		Py2vNumber(mark(a))], 1), 'immediate_mixed_number.py:251')
	py2v_unpack_elt71 := py2v_numeric_negate1(py2v_numeric_extreme1([Py2vNumber(b), Py2vNumber(a)], -1), 'immediate_mixed_number.py:251')
	r := py2v_unpack_elt70
	s := py2v_unpack_elt71
	w := py2v_unpack_elt70
	z := py2v_unpack_elt71
	mut na := py2v_numeric_extreme1([Py2vNumber(1), Py2vNumber(0.0)], 1)
	mut nb := py2v_numeric_extreme1([Py2vNumber(3), Py2vNumber(0.0)], 1)
	py2v_unpack_elt72 := py2v_numeric_extreme1([na, Py2vNumber(mark(3))], 1)
	py2v_unpack_elt73 := py2v_numeric_extreme1([nb, Py2vNumber(mark(1))], -1)
	na = py2v_unpack_elt72
	nb = py2v_unpack_elt73
	nc := py2v_unpack_elt72
	nd := py2v_unpack_elt73
	mut ea := py2v_numeric_extreme1([Py2vNumber(1), Py2vNumber(0.0)], 1)
	mut eb := py2v_numeric_extreme1([Py2vNumber(3), Py2vNumber(0.0)], 1)
	py2v_unpack_elt74 := py2v_numeric_extreme1([ea, eb], 1)
	py2v_unpack_elt75 := py2v_numeric_extreme1([eb, ea], -1)
	ea = py2v_unpack_elt74
	eb = py2v_unpack_elt75
	eb = py2v_unpack_elt74
	ea = py2v_unpack_elt75
	py2v_unpack_elt76 := py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], 1)
	py2v_unpack_elt77 := py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], -1)
	mut ox := py2v_unpack_elt76
	oy := py2v_unpack_elt77
	op := py2v_unpack_elt76
	ox = py2v_unpack_elt77
	mut d := [0, 0]
	py2v_unpack_elt78 := 1
	py2v_unpack_elt79 := py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], 1)
	d[0] = py2v_unpack_elt78
	dx := py2v_unpack_elt79
	dp := py2v_unpack_elt78
	dq := py2v_unpack_elt79
	seed := py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], 1)
	mut crate := py2v_new_crate(seed)
	py2v_unpack_elt80 := 2
	py2v_unpack_elt81 := py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], -1)
	crate.count = py2v_unpack_elt80
	cx := py2v_unpack_elt81
	cp := py2v_unpack_elt80
	cq := py2v_unpack_elt81
	kb, kn := crate.box(py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], 1)), 3
	py2v_unpack_elt82 := mark(1)
	py2v_unpack_elt83 := py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], 1)
	_ = py2v_unpack_elt82
	w1 := py2v_unpack_elt83
	_ = py2v_unpack_elt82
	w2 := py2v_unpack_elt83
	py2v_unpack_elt84 := ['ok']
	py2v_unpack_elt85 := py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], 1)
	sxs := py2v_unpack_elt84
	sn := py2v_unpack_elt85
	sys_ := py2v_unpack_elt84
	sm := py2v_unpack_elt85
	mut nl := py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], 1)
	py2v_capture86 := &a
	py2v_capture87 := &b
	py2v_capture88 := &nl
	nonlocal_chain := fn [py2v_capture86, py2v_capture87, py2v_capture88] () {
		py2v_unpack_elt89 := unsafe {
			py2v_numeric_extreme1([(*py2v_capture88), Py2vNumber((*py2v_capture86))], 1)
		}
		py2v_unpack_elt90 := unsafe {
			py2v_numeric_extreme1([(*py2v_capture88), Py2vNumber((*py2v_capture87))], -1)
		}
		unsafe { (*py2v_capture88) = py2v_unpack_elt89 }
		ny := py2v_unpack_elt90
		np := py2v_unpack_elt89
		nq := py2v_unpack_elt90
		println('${(*py2v_capture88)} ${ny} ${np} ${nq}')
	}
	nonlocal_chain()
	println(xs.str() + ' ' + n.str() + ' ' + ('${xs[1].as_int()}').str())
	println(values.str() + ' ' + m.str() + ' ' + (py2v_numeric_negate1(x, 'immediate_mixed_number.py:276')).str() + ' ' + (py2v_numeric_negate1(y, 'immediate_mixed_number.py:276')).str())
	println(u.str() + ' ' + v_.str() + ' ' + p.str() + ' ' + q.str() + ' ' + (py2v_numeric_negate1(r, 'immediate_mixed_number.py:277')).str() + ' ' + (py2v_numeric_negate1(s, 'immediate_mixed_number.py:277')).str() + ' ' + (py2v_numeric_negate1(w, 'immediate_mixed_number.py:277')).str() + ' ' + (py2v_numeric_negate1(z, 'immediate_mixed_number.py:277')).str())
	println('${na} ${nb} ${nc} ${nd} ${ea} ${eb} ${ox} ${oy} ${op}')
	println('${d} ${dx} ${dp} ${dq} ${crate.count} ${cx} ${cp} ${cq} ${kb} ${kn} ${w1} ${w2} ${nl} ${sxs[0]} ${sn} ${sys_[0]} ${sm}')
}

fn aug_kind_flip(a int, b f64) {
	mut x := py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], 1)
	py2v_old91 := x
	py2v_aug_result92 := Py2vNumber(f64(py2v_true_div1(py2v_old91.as_float(), f64(2))))
	x = py2v_aug_result92
	mut y := py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], 1)
	py2v_old93 := y
	py2v_aug_result94 := Py2vNumber(f64(py2v_old93.as_float() + 0.5))
	y = py2v_aug_result94
	mut z := py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], 1)
	py2v_old95 := z
	py2v_aug_result96 := py2v_numeric_power1(py2v_old95, Py2vNumber(int(-1)), 'immediate_mixed_number.py:288')
	z = py2v_aug_result96
	mut nl := py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], 1)
	py2v_capture97 := &nl
	flip_nl := fn [py2v_capture97] () {
		unsafe {
			py2v_old98 := (*py2v_capture97)
			py2v_aug_result99 := Py2vNumber(f64(py2v_true_div1(py2v_old98.as_float(), f64(2))))
			(*py2v_capture97) = py2v_aug_result99
		}
	}
	flip_nl()
	mut fl := 1.5
	fl += py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], 1).as_float()
	mut fl_fd := 5.5
	py2v_old100 := fl_fd
	py2v_aug_result101 := py2v_float_floor_div1(f64(py2v_old100), py2v_numeric_extreme1([
		Py2vNumber(0),
		Py2vNumber(0.1),
	], 1).as_float())
	fl_fd = py2v_aug_result101
	mut fl_mod := 5.5
	py2v_old102 := fl_mod
	py2v_aug_result103 := py2v_float_mod1(f64(py2v_old102), py2v_numeric_extreme1([
		Py2vNumber(2),
		Py2vNumber(1.5),
	], 1).as_float())
	fl_mod = py2v_aug_result103
	mut fl_div := 5.0
	py2v_old104 := fl_div
	py2v_aug_result105 := py2v_true_div1(f64(py2v_old104), py2v_numeric_extreme1([
		Py2vNumber(a),
		Py2vNumber(b),
	], 1).as_float())
	fl_div = py2v_aug_result105
	mut fl_pow := 2.0
	py2v_old106 := fl_pow
	py2v_aug_result107 := py2v_float_pow1(f64(py2v_old106), py2v_numeric_extreme1([
		Py2vNumber(2),
		Py2vNumber(1.5),
	], 1).as_float())
	fl_pow = py2v_aug_result107
	mut xs := []int{len: 2, init: index}.map(py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], 1))
	xs << [1]
	println(x.str() + ' ' + (py2v_numeric_negate1(x, 'immediate_mixed_number.py:308')).str() + ' ' + y.str() + ' ' + z.str() + ' ' + nl.str() + ' ' + (py2v_float_text1(fl)).str() + ' ' + (py2v_float_text1(fl_fd)).str() + ' ' + (py2v_float_text1(fl_mod)).str() + ' ' + (py2v_float_text1(fl_div)).str() + ' ' + (py2v_float_text1(fl_pow)).str() + ' ' + xs.str())
}

fn py2v_float_text1[T](value T) string {
	$if T is $float {
		scientific := strconv.f64_to_str(f64(value), 16)
		marker := scientific.index('e') or { return scientific.trim_left('+') }
		exponent := scientific[marker + 1..].int()
		if exponent < -4 || exponent >= 16 {
			return scientific
		}
		sign := if scientific.starts_with('-') { '-' } else { '' }
		digits := scientific[sign.len..marker].replace('.', '')
		point := exponent + 1
		if point <= 0 {
			return sign + '0.' + '0'.repeat(-point) + digits
		}
		if point >= digits.len {
			return sign + digits + '0'.repeat(point - digits.len) + '.0'
		}
		return sign + digits[..point] + '.' + digits[point..]
	} $else {
		return value.str()
	}
}

type Py2vNumber = f64 | int

fn (value Py2vNumber) str() string {
	return match value {
		f64 { py2v_float_text1(value) }
		int { value.str() }
	}
}

fn py2v_numeric_compare_float1(value Py2vNumber, other f64) int {
	if math.is_nan(other) { return 2 }
	if value is f64 {
		if math.is_nan(value) { return 2 }
		return int(value > other) - int(value < other)
	}
	if other >= 9223372036854775808.0 { return -1 }
	if other < -9223372036854775808.0 { return 1 }
	whole := int(other)
	signed := value as int
	if signed != whole { return int(signed > whole) - int(signed < whole) }
	return int(f64(whole) > other) - int(f64(whole) < other)
}

fn py2v_numeric_compare_int1(value Py2vNumber, other int) int {
	if value is int { return int(value > other) - int(value < other) }
	result := py2v_numeric_compare_float1(Py2vNumber(other), value as f64)
	return if result == 2 { 2 } else { -result }
}

fn py2v_numeric_compare1(a Py2vNumber, b Py2vNumber) int {
	return match b {
		f64 { py2v_numeric_compare_float1(a, b) }
		int { py2v_numeric_compare_int1(a, b) }
	}
}

fn py2v_numeric_extreme1(values []Py2vNumber, want int) Py2vNumber {
	mut best := values[0]
	for value in values[1..] {
		if py2v_numeric_compare1(value, best) == want { best = value }
	}
	return best
}

@[noreturn]
fn py2v_integer_overflow1(site string, operation string) {
	flush_stdout()
	eprintln('py2v_integer_overflow: ${site}: ${operation} exceeds the V int range')
	exit(1)
}

fn py2v_numeric_negate1(value Py2vNumber, site string) Py2vNumber {
	if value is int {
		if value == min_int { py2v_integer_overflow1(site, 'negation') }
		return Py2vNumber(-value)
	}
	return Py2vNumber(-(value as f64))
}

fn (value Py2vNumber) as_float() f64 {
	return match value {
		f64 { value }
		int { f64(value) }
	}
}

fn py2v_float_mod1(a f64, b f64) f64 {
	if b == 0 { panic('float modulo by zero') }
	mut r := math.fmod(a, b)
	if r != 0 {
		if (r < 0) != (b < 0) { r += b }
	} else {
		r = math.copysign(0.0, b)
	}
	return r
}

@[inline]
fn py2v_integer_mod1(a int, b int, _ string) int {
	if b == 0 { panic('ZeroDivisionError: integer modulo by zero') }
	if b == -1 { return 0 }
	r := a % b
	adjust := r != 0 && (r < 0) != (b < 0)
	return if adjust { r + b } else { r }
}

fn py2v_numeric_mod1(a Py2vNumber, b Py2vNumber, site string) Py2vNumber {
	if a is int && b is int { return Py2vNumber(py2v_integer_mod1(a, b, site)) }
	return Py2vNumber(py2v_float_mod1(a.as_float(), b.as_float()))
}

fn py2v_float_floor_div1(a f64, b f64) f64 {
	if b == 0 {
		panic('ZeroDivisionError: division by zero')
	}
	remainder := math.fmod(a, b)
	mut quotient := (a - remainder) / b
	if remainder != 0 && (remainder < 0) != (b < 0) { quotient-- }
	if quotient == 0 { return math.copysign(0.0, a / b) }
	floored := math.floor(quotient)
	return if quotient - floored > 0.5 { floored + 1.0 } else { floored }
}

@[inline]
fn py2v_integer_floor_div1(a int, b int, _ string) int {
	if b == 0 { panic('ZeroDivisionError: integer division or modulo by zero') }
	r := a % b
	adjust := r != 0 && (r < 0) != (b < 0)
	return a / b - int(adjust)
}

fn py2v_numeric_floor_div1(a Py2vNumber, b Py2vNumber, site string) Py2vNumber {
	if a is int && b is int { return Py2vNumber(py2v_integer_floor_div1(a, b, site)) }
	return Py2vNumber(py2v_float_floor_div1(a.as_float(), b.as_float()))
}

fn py2v_float_pow1(a f64, b f64) f64 {
	if a == 0 && b < 0 && math.is_finite(b) {
		panic('ZeroDivisionError: zero to a negative power')
	}
	if a < 0 && math.is_finite(a) && math.is_finite(b) && b != math.floor(b) {
		panic('py2v_unsupported_complex_power: a negative float to a fractional power is a Python complex number')
	}
	power := math.pow(a, b)
	if math.is_inf(power, 0) && math.is_finite(a) && math.is_finite(b) {
		panic("OverflowError: (34, 'Numerical result out of range')")
	}
	return power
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

fn py2v_integer_power1(a int, b int, site string) int {
	if b < 0 { panic('py2v_unsupported_integer_power: a negative exponent needs a float result') }
	mut base, mut exponent := a, b
	mut result := 1
	for exponent != 0 {
		if exponent & 1 != 0 {
			result = py2v_integer_mul1(result, base, site, 'power')
		}
		exponent >>= 1
		if exponent != 0 {
			base = py2v_integer_mul1(base, base, site, 'power')
		}
	}
	return result
}

fn py2v_numeric_power1(a Py2vNumber, b Py2vNumber, site string) Py2vNumber {
	if a is int && b is int && b >= 0 { return Py2vNumber(py2v_integer_power1(a, b, site)) }
	return Py2vNumber(py2v_float_pow1(a.as_float(), b.as_float()))
}

fn py2v_numeric_add1(a Py2vNumber, b Py2vNumber) Py2vNumber {
	if a is int && b is int { return Py2vNumber(a + b) }
	return Py2vNumber(a.as_float() + b.as_float())
}

fn py2v_float_sum1(values []f64, start f64, integer_start bool) f64 {
	mut total := start
	mut correction := 0.0
	mut first := 0
	if integer_start && values.len > 0 {
		total += values[0]
		first = 1
	}
	for value in values[first..] {
		next := total + value
		correction += if math.abs(total) >= math.abs(value) {
			(total - next) + value
		} else {
			(value - next) + total
		}
		total = next
	}
	return if correction != 0.0 && !math.is_inf(correction, 0) && !math.is_nan(correction) {
		total + correction
	} else {
		total
	}
}

fn py2v_float_sum_optional1(values []f64, start int) Py2vNumber {
	if values.len == 0 { return Py2vNumber(start) }
	return Py2vNumber(py2v_float_sum1(values, f64(start), true))
}

fn py2v_true_div1(a f64, b f64) f64 {
	if b == 0 {
		panic('division by zero')
	}
	return a / b
}

fn (value Py2vNumber) as_int() int {
	return match value {
		f64 {
			if value != value || value < -9223372036854775808.0 || value >= 9223372036854775808.0 {
				panic('py2v_unsupported_int_format_overflow: float outside V int range')
			}
			int(value)
		}
		int { value }
	}
}

fn main() {
	println((py2v_numeric_negate1(py2v_numeric_extreme1([Py2vNumber(0), Py2vNumber(-0.0)], 1), 'immediate_mixed_number.py:311')).str() + ' ' + (py2v_numeric_negate1(py2v_numeric_extreme1([
		Py2vNumber(-0.0),
		Py2vNumber(0),
	], -1), 'immediate_mixed_number.py:311')).str() + ' ' + (py2v_numeric_negate1(py2v_numeric_extreme1([
		Py2vNumber(0.0),
		Py2vNumber(0),
	], 1), 'immediate_mixed_number.py:311')).str())
	println(py2v_numeric_mod1(py2v_numeric_extreme1([Py2vNumber(mark(3)), Py2vNumber(fraction(2.25))], 1), py2v_numeric_extreme1([
		Py2vNumber(mark(2)),
		Py2vNumber(fraction(5.0)),
	], -1), 'immediate_mixed_number.py:312'))
	println(py2v_numeric_negate1(py2v_numeric_extreme1([Py2vNumber(fraction(4.5)),
		Py2vNumber(mark(-6))], -1), 'immediate_mixed_number.py:313'))
	println((py2v_numeric_extreme1([Py2vNumber(4), Py2vNumber(4.0)], -1)).str() + ' ' + (py2v_numeric_negate1(py2v_numeric_negate1(py2v_numeric_extreme1([
		Py2vNumber(3.0),
		Py2vNumber(3),
	], 1), 'immediate_mixed_number.py:314'), 'immediate_mixed_number.py:314')).str())
	println((py2v_numeric_mod1(py2v_numeric_extreme1([Py2vNumber(-4), Py2vNumber(1.5)], -1), Py2vNumber(int(3)), 'immediate_mixed_number.py:315')).str() + ' ' + (py2v_numeric_floor_div1(py2v_numeric_extreme1([
		Py2vNumber(-3.5),
		Py2vNumber(1),
	], 1), Py2vNumber(int(-3)), 'immediate_mixed_number.py:315')).str())
	println('${py2v_float_text1(py2v_float_mod1(py2v_numeric_extreme1([Py2vNumber(1), Py2vNumber(4.5)], 1).as_float(), f64(-2.5)))} ${py2v_float_text1(py2v_float_floor_div1(py2v_numeric_extreme1([
		Py2vNumber(-2.25),
		Py2vNumber(1),
	], -1).as_float(), f64(1.5)))}')
	println((py2v_numeric_mod1(Py2vNumber(int(5)), py2v_numeric_extreme1([
		Py2vNumber(2),
		Py2vNumber(1.0),
	], 1), 'immediate_mixed_number.py:317')).str() + ' ' + (py2v_numeric_floor_div1(Py2vNumber(int(-5)), py2v_numeric_extreme1([
		Py2vNumber(3.0),
		Py2vNumber(8),
	], -1), 'immediate_mixed_number.py:317')).str())
	println(py2v_numeric_floor_div1(py2v_numeric_extreme1([Py2vNumber(4.5), Py2vNumber(2)], 1), py2v_numeric_extreme1([
		Py2vNumber(2),
		Py2vNumber(3.0),
	], -1), 'immediate_mixed_number.py:318'))
	a := 4
	b := 4.5
	flag := true
	mod_x := py2v_numeric_extreme1([Py2vNumber(1), Py2vNumber(2.0)], 1)
	println('${mod_x} ${twice(5)}')
	println(('${py2v_numeric_extreme1([Py2vNumber(b), Py2vNumber(a)], 1).as_float():.2f}').str() + ' ' + ('ok ${py2v_numeric_extreme1([
		Py2vNumber(b),
		Py2vNumber(a),
	], 1).as_float():.2f}').str() + ' ' + ('${py2v_numeric_negate1(py2v_numeric_extreme1([
		Py2vNumber(b),
		Py2vNumber(a),
	], 1), 'immediate_mixed_number.py:324').as_float():.2f}').str())
	println(('${py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], 1).as_int()}').str() + ' ' + ('${py2v_numeric_extreme1([
		Py2vNumber(b),
		Py2vNumber(a),
	], 1).as_int()}').str())
	println(('${[]int{len: 2, init: index}.map(py2v_numeric_extreme1([Py2vNumber(a), Py2vNumber(b)], 1))[1].as_int()}').str() + ' ' + ('${[]int{len: 2, init: index}.map(py2v_numeric_negate1(py2v_numeric_extreme1([
		Py2vNumber(a),
		Py2vNumber(b),
	], 1), 'immediate_mixed_number.py:326'))[0].as_float():.2f}').str())
	local_ops(5, 4.5)
	local_ops(4, 4.5)
	aug_ops(2, 3.0)
	aug_ops(4, 2.0)
	aug_kind_flip(4, 2.5)
	aug_kind_flip(4, 5.0)
	aug_side_effect_ops(2, 1.5)
	aug_side_effect_ops(2, 2.5)
	aug_kind_only_side_effect()
	aug_float_targets(5, 4.5)
	aug_float_targets(2, 2.5)
	rebind_from_number(2, 3.0)
	rebind_from_number(3, 2.0)
	outer_capture(3, 3.0)
	outer_capture(3, 2.5)
	outer_shadow(3, 3.0)
	outer_shadow(3, 2.5)
	outer_for_shadow(3, 3.0)
	outer_nonlocal(3, 3.0)
	outer_nonlocal(3, 2.5)
	tuple_unpack_ops(4, 4.5)
	tuple_unpack_ops(4, 4.0)
	tuple_unpack_list_ops(5, 4.5)
	tuple_unpack_list_ops(4, 4.5)
	closure_arith_ops(4, 4.5)
	closure_arith_ops(4, 4.0)
	outer_match_walrus_shadow(3, 3.0)
	println((-(if flag { arrays.max([b, a]) or { panic('!') } } else { 0.5 })).str() + ' ' + (py2v_numeric_negate1(py2v_numeric_power1(py2v_numeric_extreme1([
		Py2vNumber(b),
		Py2vNumber(a),
	], 1), Py2vNumber(int(2)), 'immediate_mixed_number.py:354'), 'immediate_mixed_number.py:354')).str())
}
