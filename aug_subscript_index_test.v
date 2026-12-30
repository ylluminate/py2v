module main

import os

fn run_py2v_snippet(root string, tag string, py_src string) (int, string, int, string, string) {
	tmp_base := os.getenv_opt('TMPDIR') or { os.temp_dir() }
	tmp := os.join_path(tmp_base, 'py2v_aug_idx_${tag}_${os.getpid()}')
	main_dir := os.join_path(tmp, 'main')
	os.mkdir_all(main_dir) or { panic(err) }
	defer { os.rmdir_all(tmp) or {} }
	src_py := os.join_path(tmp, 'prog.py')
	out_v := os.join_path(main_dir, 'prog.v')
	os.write_file(src_py, py_src) or { panic(err) }
	python := $if windows { 'python' } $else { 'python3' }
	mod := run_frontend(python, os.join_path(root, 'frontend', 'ast_dump.py'), src_py, '',
		'') or { panic(err) }
	mut t := new_transpiler()
	v_code := t.visit_module(mod)
	os.write_file(out_v, v_code) or { panic(err) }
	old_vmodules := os.getenv('VMODULES')
	os.setenv('VMODULES', root, true)
	defer {
		if old_vmodules == '' {
			os.unsetenv('VMODULES')
		} else {
			os.setenv('VMODULES', old_vmodules, true)
		}
	}
	v_res := os.exec([@VEXE, 'run', out_v])
	py_res := os.exec([python, src_py])
	return v_res.exit_code, v_res.output, py_res.exit_code, py_res.output, v_code
}

fn test_captured_aug_assign_bool_and_side_effect_indices() {
	root := os.dir(@FILE)
	v_rc, v_out, py_rc, py_out, _ := run_py2v_snippet(root, 'bool_side', 'from ctypes import c_uint64, c_int64, c_uint32, c_int8

def mod_bool(i: bool) -> None:
    xs = [5, 7]
    xs[i] %= 3
    print("mod_bool", i, xs)

def mod_int(i: int) -> None:
    xs = [5, 7]
    xs[i] %= 3
    print("mod_int", i, xs)

def expr_bool(a: int, flag: bool) -> None:
    xs = [5, 7]
    xs[True] %= 3
    xs[not flag] %= 4
    xs[a > 0] %= 2
    xs[a > 0 and not flag] %= 2
    print("expr_bool", xs)

def paired_side_effect() -> None:
    xs1 = [1, 5]
    c_pick1 = 0
    c_rhs1 = 0
    def pick_true() -> bool:
        nonlocal c_pick1
        c_pick1 += 1
        print("pick_true")
        return True
    def append_rhs1() -> int:
        nonlocal c_rhs1
        c_rhs1 += 1
        print("rhs1")
        xs1.append(9)
        return 3
    xs1[pick_true()] += append_rhs1()
    print("paired_true", c_pick1, c_rhs1, xs1)

    xs2 = [1, 5]
    c_pick2 = 0
    c_rhs2 = 0
    def pick_neg1() -> int:
        nonlocal c_pick2
        c_pick2 += 1
        print("pick_neg1")
        return -1
    def append_rhs2() -> int:
        nonlocal c_rhs2
        c_rhs2 += 1
        print("rhs2")
        xs2.append(9)
        return 3
    xs2[pick_neg1()] += append_rhs2()
    print("paired_neg1", c_pick2, c_rhs2, xs2)

def missing_bool_map_key() -> None:
    d: dict[bool, int] = {False: 5}
    z = 0
    try:
        d[True] %= (1 // z)
    except KeyError as e:
        print("bool_map_key_first", e)
    d[False] %= 3
    print("bool_map_ok", d[False])

def valid_fixed_width(u: c_uint64, w: c_int64, s8: c_int8) -> None:
    xs = [5, 7]
    xs[u] %= 3
    xs[w] %= 4
    xs[s8] %= 2
    fs = [8.0, 10.0]
    fs[u] /= 2.0
    fs[w] /= 2.0
    d = 2.0
    fs[u] /= d
    print("fixed_ok", xs, fs)

def div_bool(i: bool) -> None:
    fs = [8.0, 10.0]
    fs[i] /= 2.0
    print("div_bool", i, fs)

def div_mutating_rhs(w: c_int64, zero: c_int64) -> None:
    xs = [8.0, 10.0]
    def divisor() -> float:
        xs.append(6.0)
        return 2.0
    xs[w] /= divisor()
    print("div_mut_neg", xs)

    xs0 = [8.0, 10.0]
    def divisor0() -> float:
        xs0.append(6.0)
        return 2.0
    xs0[zero] /= divisor0()
    print("div_mut_zero", xs0)

    ys = [8.0, 10.0]
    def fdiv() -> float:
        ys.append(6.0)
        return 3.0
    ys[w] //= fdiv()
    print("fdiv_mut_neg", ys)

    zs = [2.0, 3.0]
    def exp_rhs() -> float:
        zs.append(5.0)
        return 2.0
    zs[w] **= exp_rhs()
    print("pow_mut_neg", zs)

mod_bool(False)
mod_bool(True)
mod_int(0)
mod_int(1)
expr_bool(1, False)
paired_side_effect()
missing_bool_map_key()
valid_fixed_width(0, -1, -2)
div_bool(False)
div_bool(True)
div_mutating_rhs(-1, 0)
')
	assert py_rc == 0, py_out
	assert v_rc == 0, v_out
	assert v_out.trim_space() == py_out.trim_space(), 'v:\n${v_out}\npy:\n${py_out}'
}

fn test_captured_aug_assign_fixed_width_div_by_zero() {
	root := os.dir(@FILE)
	v_rc, v_out, py_rc, py_out, _ := run_py2v_snippet(root, 'div_zero', 'from ctypes import c_uint64

def f(u: c_uint64, d: float) -> None:
    xs = [8.0, 10.0]
    xs[u] /= d
    print("WROTE", xs)

f(0, 0.0)
')
	assert py_rc != 0 && py_out.contains('ZeroDivisionError'), py_out
	assert v_rc != 0 && v_out.contains('division by zero'), v_out
	assert !v_out.contains('WROTE'), v_out
}

fn test_captured_aug_assign_float_list_with_mixed_number_rhs() {
	root := os.dir(@FILE)
	// s4cl8 / s4cx12: positive float list `**=` (`left_type == 'f64'`) and float list `/=`
	// with Py2vNumber (`max(a, b)`) must convert via .as_float() on both direct `int` and
	// captured `c_int64` paths and match CPython across ordinary-int, ordinary-float,
	// fractional, zero-divisor (`ZeroDivisionError`), and nonzero-guarded divisors.
	v_rc, v_out, py_rc, py_out, _ := run_py2v_snippet(root, 'mixed_num_pow_div_pair', 'from ctypes import c_int64

def run_pair(i: int, w: c_int64, a: int, b: float) -> None:
    d_pow = [2.0, 9.0]; c_pow = [2.0, 9.0]
    d_pow[i] **= max(a, b); c_pow[w] **= max(a, b)
    print("pow", d_pow, c_pow, d_pow == c_pow)

def run_div_pair(i: int, w: c_int64, a: int, b: float) -> None:
    d_div = [12.0, 9.0]; c_div = [12.0, 9.0]
    d_div[i] /= max(a, b); c_div[w] /= max(a, b)
    print("div", d_div, c_div, d_div == c_div)
    d_nz = [12.0, 9.0]; c_nz = [12.0, 9.0]
    rhs = max(a, b)
    if rhs != 0:
        d_nz[i] /= rhs; c_nz[w] /= rhs
    print("div_nz", d_nz, c_nz, d_nz == c_nz)

run_pair(0, 0, 3, 2.5)
run_pair(0, 0, 2, 2.5)
run_pair(0, 0, 0, 0.1)
run_pair(0, 0, 0, 0.0)
run_div_pair(0, 0, 3, 2.5)
run_div_pair(0, 0, 2, 2.5)
run_div_pair(0, 0, 0, 0.1)
')
	assert py_rc == 0, py_out
	assert v_rc == 0, v_out
	assert v_out.trim_space() == py_out.trim_space(), 'v:\n${v_out}\npy:\n${py_out}'

	for item in [
		['div_zero_direct',
			'def f(i: int, a: int, b: float) -> None:\n    zs = [12.0, 9.0]\n    zs[i] /= max(a, b)\n    print("AFTER", zs)\nf(0, 0, 0.0)\n'],
		['div_zero_captured',
			'from ctypes import c_int64\ndef f(w: c_int64, a: int, b: float) -> None:\n    zs = [12.0, 9.0]\n    zs[w] /= max(a, b)\n    print("AFTER", zs)\nf(0, 0, 0.0)\n'],
	] {
		v_rc_dz, v_out_dz, py_rc_dz, py_out_dz, _ := run_py2v_snippet(root, item[0], item[1])
		assert py_rc_dz != 0 && py_out_dz.contains('ZeroDivisionError'), '${item[0]} py: ${py_out_dz}'
		assert v_rc_dz != 0 && v_out_dz.contains('division by zero'), '${item[0]} v: ${v_out_dz}'
		assert !v_out_dz.contains('AFTER'), '${item[0]} wrote list: ${v_out_dz}'
	}

	// Scalar f64 `//=` with Py2vNumber (left_type == 'f64') uses float_floor_division
	// (`[9.0]` for 0.1, `ZeroDivisionError` for 0.0) rather than raw `math.floor`.
	v_rc_fd, v_out_fd, py_rc_fd, py_out_fd, _ := run_py2v_snippet(root, 'scalar_f64_fdiv',
		'def f(a: int, b: float) -> None:
    x = 1.0
    x //= max(a, b)
    print(x)

f(0, 0.1)
')
	assert py_rc_fd == 0, py_out_fd
	assert v_rc_fd == 0, v_out_fd
	assert v_out_fd.trim_space() == py_out_fd.trim_space(), 'v:\n${v_out_fd}\npy:\n${py_out_fd}'

	v_rc_fd0, v_out_fd0, py_rc_fd0, py_out_fd0, _ := run_py2v_snippet(root, 'scalar_f64_fdiv_zero',
		'def f(a: int, b: float) -> None:
    x = 1.0
    x //= max(a, b)
    print("AFTER", x)

f(0, 0.0)
')
	assert py_rc_fd0 != 0 && py_out_fd0.contains('ZeroDivisionError'), py_out_fd0
	assert v_rc_fd0 != 0 && v_out_fd0.contains('division by zero'), v_out_fd0
	assert !v_out_fd0.contains('AFTER'), v_out_fd0
}

fn test_captured_vs_direct_float_aug_assign_py2vnumber_matrix() {
	root := os.dir(@FILE)
	// Paired zero-to-negative power on f64 list: both direct and captured raise
	// ZeroDivisionError via py2v_float_pow1.
	for item in [
		['pow_zero_neg_direct',
			'def f(i: int, a: int, b: float) -> None:\n    zs = [0.0, 2.0]\n    zs[i] **= min(a, b)\n    print("AFTER", zs)\nf(0, -2, -1.5)\n'],
		['pow_zero_neg_captured',
			'from ctypes import c_int64\ndef f(w: c_int64, a: int, b: float) -> None:\n    zs = [0.0, 2.0]\n    zs[w] **= min(a, b)\n    print("AFTER", zs)\nf(0, -2, -1.5)\n'],
	] {
		v_rc_p, v_out_p, py_rc_p, py_out_p, _ := run_py2v_snippet(root, item[0], item[1])
		assert py_rc_p != 0 && py_out_p.contains('ZeroDivisionError'), '${item[0]} py: ${py_out_p}'
		assert v_rc_p != 0 && v_out_p.contains('ZeroDivisionError'), '${item[0]} v: ${v_out_p}'
		assert !v_out_p.contains('AFTER'), '${item[0]} wrote list: ${v_out_p}'
	}

	// With full float-list Py2vNumber augmented assignment lowering, BOTH direct `int`
	// and captured `c_int64` paths match CPython across all 7 ops (+=, -=, *=, /=, //=,
	// %=, **=), raise exact ZeroDivisionError/modulo-by-zero on 0.0, and fail identically
	// on negative-base fractional power (unsupported complex result).
	v_rc_m, v_out_m, py_rc_m, py_out_m, _ := run_py2v_snippet(root, 'mixed_num_all_ops_pair',
		'from ctypes import c_int64

def run_all(i: int, w: c_int64, a: int, b: float) -> None:
    d_add = [2.5, 9.0]; c_add = [2.5, 9.0]
    d_add[i] += max(a, b); c_add[w] += max(a, b)
    d_sub = [2.5, 9.0]; c_sub = [2.5, 9.0]
    d_sub[i] -= max(a, b); c_sub[w] -= max(a, b)
    d_mul = [2.5, 9.0]; c_mul = [2.5, 9.0]
    d_mul[i] *= max(a, b); c_mul[w] *= max(a, b)
    d_fd = [1.0, 2.0]; c_fd = [1.0, 2.0]
    d_fd[i] //= max(a, b); c_fd[w] //= max(a, b)
    d_mod = [1.0, 9.0]; c_mod = [1.0, 9.0]
    d_mod[i] %= max(a, b); c_mod[w] %= max(a, b)
    print(d_add, c_add, d_sub, c_sub, d_mul, c_mul, d_fd, c_fd, d_mod, c_mod)

run_all(0, 0, 3, 2.5)
run_all(0, 0, 2, 2.5)
run_all(0, 0, 0, 0.1)
')
	assert py_rc_m == 0, py_out_m
	assert v_rc_m == 0, v_out_m
	assert v_out_m.trim_space() == py_out_m.trim_space(), 'v:\n${v_out_m}\npy:\n${py_out_m}'

	for item in [
		['fdiv_zero_direct',
			'def f(i: int, a: int, b: float) -> None:\n    fs = [1.0, 2.0]\n    fs[i] //= max(a, b)\n    print("AFTER", fs)\nf(0, 0, 0.0)\n',
			'division by zero'],
		['fdiv_zero_captured',
			'from ctypes import c_int64\ndef f(w: c_int64, a: int, b: float) -> None:\n    fs = [1.0, 2.0]\n    fs[w] //= max(a, b)\n    print("AFTER", fs)\nf(0, 0, 0.0)\n',
			'division by zero'],
		['mod_zero_direct',
			'def f(i: int, a: int, b: float) -> None:\n    zs = [1.0, 9.0]\n    zs[i] %= max(a, b)\n    print("AFTER", zs)\nf(0, 0, 0.0)\n',
			'modulo by zero'],
		['mod_zero_captured',
			'from ctypes import c_int64\ndef f(w: c_int64, a: int, b: float) -> None:\n    zs = [1.0, 9.0]\n    zs[w] %= max(a, b)\n    print("AFTER", zs)\nf(0, 0, 0.0)\n',
			'modulo by zero'],
	] {
		v_rc_z, v_out_z, py_rc_z, py_out_z, _ := run_py2v_snippet(root, item[0], item[1])
		assert py_rc_z != 0 && py_out_z.contains('ZeroDivisionError'), '${item[0]} py: ${py_out_z}'
		assert v_rc_z != 0 && v_out_z.contains(item[2]), '${item[0]} v: ${v_out_z}'
		assert !v_out_z.contains('AFTER'), '${item[0]} wrote list: ${v_out_z}'
	}

	// Dynamic `f64 **= Py2vNumber` on stable direct targets shares `py2v_float_pow`'s
	// runtime domain check (matching ordinary `f64 **= f64`): the same function succeeds
	// and matches CPython on real-valued calls (counting `PICK_RAN` once per call), and
	// compiles cleanly then stops at runtime with `py2v_unsupported_complex_power` (after
	// `PICK_RAN` runs once and before `AFTER`) on negative-base fractional exponents.
	for item in [
		['pow_real_captured',
			'from ctypes import c_int64\ndef pick(w: c_int64) -> c_int64:\n    print("PICK_RAN")\n    return w\ndef f(w: c_int64, a: int, b: float) -> None:\n    zs = [-2.0, 2.0]\n    zs[pick(w)] **= max(a, b)\n    print("AFTER", zs)\nf(1, 0, 0.5)\nf(0, 2, 0.5)\n'],
		['pow_real_direct',
			'def pick(i: int) -> int:\n    print("PICK_RAN")\n    return i\ndef f(i: int, a: int, b: float) -> None:\n    zs = [-2.0, 2.0]\n    zs[pick(i)] **= max(a, b)\n    print("AFTER", zs)\nf(1, 0, 0.5)\nf(0, 2, 0.5)\n'],
	] {
		v_rc_r, v_out_r, py_rc_r, py_out_r, _ := run_py2v_snippet(root, item[0], item[1])
		assert py_rc_r == 0, '${item[0]} py: ${py_out_r}'
		assert v_rc_r == 0, '${item[0]} v: ${v_out_r}'
		assert v_out_r.trim_space() == py_out_r.trim_space(), '${item[0]} v:\n${v_out_r}\npy:\n${py_out_r}'
		assert v_out_r.count('PICK_RAN') == 2, '${item[0]} expected 2 PICK_RAN (1 per call): ${v_out_r}'
	}

	for item in [
		['complex_pow_captured',
			'from ctypes import c_int64\ndef pick(w: c_int64) -> c_int64:\n    print("PICK_RAN")\n    return w\ndef f(w: c_int64, a: int, b: float) -> None:\n    zs = [-2.0, 2.0]\n    zs[pick(w)] **= max(a, b)\n    print("AFTER", zs)\nf(0, 0, 0.5)\n'],
		['complex_pow_direct',
			'def pick(i: int) -> int:\n    print("PICK_RAN")\n    return i\ndef f(i: int, a: int, b: float) -> None:\n    zs = [-2.0, 2.0]\n    zs[pick(i)] **= max(a, b)\n    print("AFTER", zs)\nf(0, 0, 0.5)\n'],
		['complex_pow_plain_float_control',
			'def pick(i: int) -> int:\n    print("PICK_RAN")\n    return i\ndef f(i: int) -> None:\n    zs = [-2.0, 2.0]\n    zs[pick(i)] **= 0.5\n    print("AFTER", zs)\nf(0)\n'],
	] {
		v_rc_c, v_out_c, _, _, v_code_c := run_py2v_snippet(root, item[0], item[1])
		assert v_code_c.contains('py2v_float_pow'), '${item[0]} did not lower through py2v_float_pow:\n${v_code_c}'
		if item[0] != 'complex_pow_plain_float_control' {
			pow_pos := v_code_c.index(':= py2v_float_pow') or { -1 }
			store_pos := v_code_c.index('] = py2v_aug_result') or { -1 }
			assert pow_pos >= 0 && store_pos > pow_pos, '${item[0]} did not compute py2v_float_pow before list write:\n${v_code_c}'
		}
		assert !v_out_c.contains('error:'), '${item[0]} failed compilation instead of runtime stop: ${v_out_c}'
		assert v_rc_c != 0, '${item[0]} unexpectedly succeeded: ${v_out_c}'
		assert v_out_c.count('PICK_RAN') == 1, '${item[0]} expected 1 PICK_RAN before runtime stop: ${v_out_c}'
		assert !v_out_c.contains('AFTER'), '${item[0]} reached AFTER: ${v_out_c}'
		assert v_out_c.contains('V panic: py2v_unsupported_complex_power:'), '${item[0]} unexpected output: ${v_out_c}'
	}
}

fn test_captured_aug_assign_wide_index_raises_index_error() {
	root := os.dir(@FILE)
	cases := [
		'from ctypes import c_uint64\ndef f(u: c_uint64) -> None:\n    xs = [1.5, 5.5]\n    xs[u] += 1.0\n    print("WROTE", xs)\nf(1 << 32)\n',
		'from ctypes import c_uint64\ndef f(u: c_uint64) -> None:\n    xs = [1.5, 5.5]\n    xs[u] += 1.0\n    print("WROTE", xs)\nf((1 << 32) + 1)\n',
		'from ctypes import c_uint64\ndef f(u: c_uint64) -> None:\n    xs = [5, 7]\n    xs[u] %= 3\n    print("WROTE", xs)\nf(1 << 32)\n',
		'from ctypes import c_int64\ndef f(w: c_int64) -> None:\n    xs = [5, 7]\n    xs[w] %= 3\n    print("WROTE", xs)\nf((1 << 32) + 1)\n',
		'from ctypes import c_int64\ndef f(w: c_int64) -> None:\n    xs = [5, 7]\n    xs[w] %= 3\n    print("WROTE", xs)\nf(1 << 32)\n',
		'from ctypes import c_int64\ndef f(w: c_int64) -> None:\n    xs = [5, 7]\n    xs[w] %= 3\n    print("WROTE", xs)\nf(-(1 << 32))\n',
		'from ctypes import c_uint32\ndef f(u: c_uint32) -> None:\n    xs = [5, 7]\n    xs[u] %= 3\n    print("WROTE", xs)\nf(0xffffffff)\n',
		'from ctypes import c_uint64\ndef f(u: c_uint64) -> None:\n    xs = [8.0, 10.0]\n    xs[u] /= 2.0\n    print("WROTE", xs)\nf(1 << 32)\n',
		'from ctypes import c_uint64\ndef f(u: c_uint64) -> None:\n    xs = [8.0, 10.0]\n    xs[u] /= 2.0\n    print("WROTE", xs)\nf((1 << 32) + 1)\n',
		'from ctypes import c_int64\ndef f(w: c_int64) -> None:\n    xs = [8.0, 10.0]\n    xs[w] /= 2.0\n    print("WROTE", xs)\nf(1 << 32)\n',
	]
	for idx, src in cases {
		v_rc, v_out, py_rc, py_out, v_code := run_py2v_snippet(root, 'wide_${idx}', src)
		assert py_rc != 0 && py_out.contains('IndexError'), 'case ${idx} python: ${py_out}'
		assert v_rc != 0, 'case ${idx} unexpectedly succeeded: ${v_out}'
		assert !v_out.contains('WROTE'), 'case ${idx} silently wrote list: ${v_out}'
		assert v_out.contains('index out of range'), 'case ${idx} did not raise bounds error: ${v_out}'
		if idx >= 7 {
			assert v_code.contains('>= u64(') || v_code.contains('>= i64('), 'case ${idx} missing fixed-width bounds guard in V:\n${v_code}'
		}
	}
}

fn has_mixed_boolop_diag(v_out string) bool {
	for line in v_out.split_into_lines() {
		if line.contains('error:') && line.contains('operand for `&&`')
			&& line.contains('not a boolean') {
			return true
		}
	}
	return false
}

fn test_mixed_boolop_index_never_reduces_to_bool() {
	// Negative control: a synthetic unrelated error followed by the same `&&`
	// source excerpt must not satisfy the primary diagnostic-line check.
	assert !has_mixed_boolop_diag('prog.v:3:1: error: undefined ident: `xs`\n    3 | \t_ := flag && -1\n')
	assert has_mixed_boolop_diag('prog.v:3:15: error: right operand for `&&` is not a boolean\n    3 | \t_ := flag && -1\n')
	root := os.dir(@FILE)
	cases := [
		[
			'def f(flag: bool) -> None:\n    xs = [4.5, 5.5, 9.5]\n    xs[flag and -1] %= 3\n    print(xs)\nf(False)\nf(True)\n',
			'[1.5, 5.5, 9.5]\n[4.5, 5.5, 0.5]',
		],
		[
			'def f(flag: bool) -> None:\n    grid = [[4.5, 5.5, 9.5]]\n    grid[0][flag and -1] %= 3\n    print(grid)\nf(False)\nf(True)\n',
			'[[1.5, 5.5, 9.5]]\n[[4.5, 5.5, 0.5]]',
		],
		[
			'def f(flag: bool) -> None:\n    xs = [4.5, 5.5, 9.5]\n    xs[True if flag else (flag and -1)] %= 3\n    print(xs)\nf(False)\nf(True)\n',
			'[1.5, 5.5, 9.5]\n[4.5, 2.5, 9.5]',
		],
	]
	for idx, pair in cases {
		v_rc, v_out, py_rc, py_out, v_code := run_py2v_snippet(root, 'mixed_boolop_${idx}', pair[0])
		assert py_rc == 0, 'case ${idx} python failed: ${py_out}'
		assert py_out.trim_space() == pair[1], 'case ${idx} python output:\n${py_out}'
		assert !v_code.contains('[int(py2v_index'), 'case ${idx} coerced mixed BoolOp to bool:\n${v_code}'
		assert !v_code.contains('[int(flag &&'), 'case ${idx} coerced mixed BoolOp to bool:\n${v_code}'
		if v_rc == 0 {
			assert v_out.trim_space() == py_out.trim_space(), 'case ${idx} v:\n${v_out}\npy:\n${py_out}'
		} else {
			assert !v_out.contains('2.5'), 'case ${idx} corrupted slot 1: ${v_out}'
			assert has_mixed_boolop_diag(v_out), 'case ${idx} failed for unrelated reason: ${v_out}'
		}
	}
}
