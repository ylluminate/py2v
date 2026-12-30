module main

import os

fn test_boxed_any_lists_keep_mixed_number_kind_on_existing_paths() {
	root := os.dir(@FILE)
	tmp_base := os.getenv_opt('TMPDIR') or { os.temp_dir() }
	tmp := os.join_path(tmp_base, 'py2v_mixed_any_${os.getpid()}')
	os.mkdir_all(tmp) or { panic(err) }
	defer { os.rmdir_all(tmp) or {} }
	src_py := os.join_path(tmp, 'mixed_number_any.py')
	out_v := os.join_path(tmp, 'mixed_number_any.v')
	os.write_file(src_py, 'from typing import Any

def ann_any(a: int, b: float) -> None:
    row: Any = [1, max(a, b)]
    print(row)

def ann_list_any() -> None:
    samples = [1.5, 2.0]
    row: list[Any] = ["total", sum([x for x in samples if x < 0.0])]
    print(row)

def ret_list_any() -> list[Any]:
    samples = [1.5, 2.0]
    return ["total", sum([x for x in samples if x < 0.0])]

def ret_bare_list() -> list:
    samples = [1.5, 2.0]
    return ["total", sum([x for x in samples if x < 0.0])]

def show_row(xs: list[Any], n: int) -> None:
    print(xs, n)

def unpack_boxed() -> None:
    samples = [1.5, 2.0]
    row, n = ["total", sum([x for x in samples if x < 0.0])], 3
    row2, m = ["total", sum(samples)], 4
    show_row(row, n)
    show_row(row2, m)

def touch_list(xs: list[float], b: float) -> float:
    print("touch_list")
    xs[0] = 100.0
    return b

def aug_list_side_effect(a: int, b: float) -> None:
    xs = [5.5]
    xs[0] += max(a, touch_list(xs, b))
    print(xs[0])
    xs[0] = 5.5
    xs[0] %= max(a, touch_list(xs, b))
    print(xs[0])
    xs[0] = 5.5
    xs[0] //= max(a, touch_list(xs, b))
    print(xs[0])

class Box:
    total: float
    def __init__(self, total: float) -> None:
        self.total = total

def touch_box(box: Box, b: float) -> float:
    print("touch_box")
    box.total = 100.0
    return b

def aug_box_side_effect(a: int, b: float) -> None:
    box = Box(5.5)
    box.total %= max(a, touch_box(box, b))
    print(box.total)
    box.total = 5.5
    box.total //= max(a, touch_box(box, b))
    print(box.total)
    totals = {"k": 5.5}
    totals["k"] %= max(2, 1.5)
    print(totals["k"])
    levels = [0.5, 1.5]
    def grow_levels() -> float:
        for i in range(64):
            levels.append(float(i))
        return b
    levels[0] += max(a, grow_levels())
    print(levels[0], len(levels))
    d = {"k": 5.5}
    def grow_dict() -> float:
        for i in range(64):
            d[str(i)] = float(i)
        return b
    d["k"] %= max(a, grow_dict())
    print(d["k"], len(d))
    rebound = [5.5]
    def swap_list() -> float:
        nonlocal rebound
        rebound = [100.0]
        return b
    rebound[0] += max(a, swap_list())
    print(rebound[0])
    meter = Box(5.5)
    def swap_meter() -> None:
        nonlocal meter
        meter = Box(100.0)
    meter.total += max(a, b)
    print(meter.total)
    meter.total += -max(a, b)
    print(meter.total)
    meter.total += max(a, b) + 1
    print(meter.total)
    meter.total += max(a, b) % 2
    print(meter.total)
    swap_meter()
    print(meter.total)
    nd = {"k": 5.5}
    def swap_nd() -> None:
        nonlocal nd
        nd = {"k": 100.0}
    nd["k"] += max(a, b)
    print(nd["k"])
    nd["k"] += max(a, b) % 2
    print(nd["k"])
    swap_nd()
    print(nd["k"])

class Meter:
    total: float
    def __init__(self, total: float) -> None:
        self.total = total

class Holder:
    def __init__(self) -> None:
        self.meters: list[Meter] = [Meter(5.5)]
        self.totals: dict[str, float] = {"k": 5.5}
    def bump(self, a: int, b: float) -> None:
        self.meters[0].total += max(a, b)
        self.meters[0].total -= min(a, b)
        self.meters[0].total *= max(a, b)
        self.meters[0].total /= max(a, b)
        self.totals["k"] += max(a, b)
        self.totals["k"] %= max(a, b)
        print(self.meters[0].total, self.totals["k"])

def nested_pure_float_aug(a: int, b: float) -> None:
    h = Holder()
    h.bump(a, b)
    meters = [Box(5.5)]
    meters[0].total += max(a, b)
    meters[0].total //= max(a, b)
    print(meters[0].total)
    grid: dict[str, dict[str, float]] = {"a": {"x": 5.5}}
    grid["a"]["x"] += max(a, b)
    grid["a"]["x"] **= max(a, b)
    print(grid["a"]["x"])
    rows = [[0.5, 5.5]]
    rows[0][1] += max(a, b)
    print(rows[0][1])
    dm = {"a": 1.0}
    z = 0.0
    try:
        dm["missing"] += max(1, 1.0 / z)
    except KeyError:
        print("KeyError_rhs")
    try:
        dm["missing"] /= max(0, -0.5)
    except KeyError:
        print("KeyError_op")
    d_lhs: dict[str, float] = {}
    d_rhs: dict[str, float] = {}
    try:
        d_lhs["left"] += max(1, d_rhs["right"])
    except KeyError as e:
        print("both_absent", e)
    d_lhs["left"] = 2.5
    try:
        d_lhs["left"] += max(1, d_rhs["right"])
    except KeyError as e:
        print("left_only", e)
    d_rhs["right"] = 3.5
    d_lhs["left"] += max(1, d_rhs["right"])
    print("both_present", d_lhs["left"])
    d_ki: dict[str, float] = {}
    ki_arr: list[float] = [2.5]
    try:
        d_ki["left"] += max(1, ki_arr[99])
    except KeyError:
        print("key_before_index")
    m_mod = [Meter(5.5)]
    bs: list[float] = [b]
    m_mod[0].total += max(a, bs[0])
    print("meter_rhs_sub", m_mod[0].total)
    m_mod[0].total += max(a, b) % 2
    m_mod[0].total += max(a, b) // 2
    flag: bool = True
    m_mod[0].total += max(a, b) if flag else min(a, b)
    print(m_mod[0].total)
    m_dict = [Meter(5.5)]
    other_d: dict[str, float] = {}
    try:
        m_dict[0].total += max(1, other_d["right"])
    except KeyError as e:
        print("meter_rhs_missing", e, m_dict[0].total)
    other_d["right"] = 2.5
    m_dict[0].total += max(1, other_d["right"])
    print("meter_rhs_present", m_dict[0].total)
    try:
        grid["missing"]["x"] += max(1, 1.0 / z)
    except KeyError as e:
        print("grid_key_before_div", e)
    d_sh: dict[str, float] = {}
    sh = -1
    try:
        d_sh["missing"] += max(a, b) if (a << sh) else min(a, b)
    except KeyError:
        print("key_before_shift")
    for idx in [1, -1]:
        xs_neg = [1.5, 5.5]
        xs_neg[idx] += max(3, bs[0])
        print("xs_neg", idx, xs_neg)
    for idx in [0, -1]:
        ms_neg = [Meter(1.5), Meter(5.5)]
        ms_neg[idx].total += max(a, bs[0])
        print("ms_neg", idx, ms_neg[0].total, ms_neg[1].total)
    rs_neg = [[0.5, 1.5], [2.5, 5.5]]
    ri = -1
    rj = -1
    rs_neg[ri][rj] += max(a, bs[0])
    print("rs_neg", rs_neg)
    md_neg: list[dict[str, float]] = [{"x": 1.5}, {"x": 5.5}]
    md_neg[ri]["x"] += max(a, bs[0])
    print("md_neg", md_neg[0]["x"], md_neg[1]["x"])
    for bidx in [False, True]:
        xb = [1.5, 5.5]
        xb[bidx] += max(3, 2.5)
        mb = [Meter(1.5), Meter(5.5)]
        mb[bidx].total += max(a, bs[0])
        rb = [[1.5, 2.5], [3.5, 5.5]]
        rb[bidx][bidx] += max(a, bs[0])
        print("bool_idx", bidx, xb, mb[0].total, mb[1].total, rb)
    db: dict[bool, float] = {False: 1.5}
    try:
        db[True] += max(1, 1.0 / z)
    except KeyError as e:
        print("bool_map_missing", e)
    db[False] += max(3, 2.5)
    print("bool_map_present", db[False])

def nested_def_shared_list_aug(a: int, b: float) -> None:
    xs = [5]
    def mod_inner() -> None:
        xs[0] %= a
    mod_inner()
    ys = [5.5]
    def num_inner() -> None:
        ys[0] += max(a, b)
        ys[0] /= max(a, b)
    num_inner()
    def local_alias_inner() -> None:
        zs = [5.5]
        alias = zs
        zs[0] += max(a, b)
        print("local_alias", zs, alias)
    local_alias_inner()
    print("nested_shared", xs, ys)

def closure_loop_bound_aug(fs: list[float], ints: list[int], a: int, b: float, flag: bool) -> None:
    for w in fs:
        pass
    for i in ints:
        pass
    n = max(a, b)
    nf = 1.0
    nf2 = 1.0
    ys = [1.0]
    def inner() -> None:
        nonlocal n, nf, nf2
        acc_f = 1.0
        acc_f += w if flag else 0.5
        acc_i = 1
        acc_i += i if flag else 0
        n += i if flag else 0
        nf += max(a, w)
        nf2 += max(a, w) if flag else max(a, 0.5)
        ys[0] += w if flag else 0.5
        print("loop_bound_inner", acc_f, acc_i)
    inner()
    print("loop_bound_outer", n, nf, nf2, ys)

ann_any(5, 4.5)
ann_any(5, 5.5)
ann_list_any()
print(ret_list_any())
print(ret_bare_list())
unpack_boxed()
aug_list_side_effect(2, 1.5)
aug_list_side_effect(2, 2.5)
aug_box_side_effect(2, 1.5)
aug_box_side_effect(2, 2.5)
nested_pure_float_aug(2, 1.5)
nested_pure_float_aug(2, 2.5)
nested_def_shared_list_aug(3, 2.5)
nested_def_shared_list_aug(4, 2.5)
closure_loop_bound_aug([1.5, 2.5], [2, 3], 4, 2.5, True)
closure_loop_bound_aug([1.5, 2.5], [2, 3], 2, 2.5, False)
') or { panic(err) }
	python := $if windows { 'python' } $else { 'python3' }
	mod := run_frontend(python, os.join_path(root, 'frontend', 'ast_dump.py'), src_py, '',
		'') or { panic(err) }
	mut t := new_transpiler()
	v_code := t.visit_module(mod)
	assert !v_code.contains('py2v_unsupported_mixed_number'), v_code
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
	out_bin := os.join_path(tmp, 'mixed_number_any' + $if windows { '.exe' } $else { '.bin' })
	build_res := os.exec([@VEXE, '-o', out_bin, out_v])
	assert build_res.exit_code == 0, build_res.output
	v_res := os.exec([out_bin])
	assert v_res.exit_code == 0, v_res.output
	py_res := os.exec([python, src_py])
	assert py_res.exit_code == 0, py_res.output
	assert v_res.output.trim_space() == py_res.output.trim_space(), 'v:\n${v_res.output}\npy:\n${py_res.output}'
}

fn test_matmult_with_mixed_number_fails_build() {
	root := os.dir(@FILE)
	tmp_base := os.getenv_opt('TMPDIR') or { os.temp_dir() }
	tmp := os.join_path(tmp_base, 'py2v_mixed_matmult_${os.getpid()}')
	os.mkdir_all(tmp) or { panic(err) }
	defer { os.rmdir_all(tmp) or {} }
	python := $if windows { 'python' } $else { 'python3' }
	old_vmodules := os.getenv('VMODULES')
	os.setenv('VMODULES', root, true)
	defer {
		if old_vmodules == '' {
			os.unsetenv('VMODULES')
		} else {
			os.setenv('VMODULES', old_vmodules, true)
		}
	}
	for i, snippet in ['print(max(4, 2.5) @ 1)\n', 'print(max(4, 2.5) @ 1.5)\n'] {
		src_py := os.join_path(tmp, 'matmult_${i}.py')
		out_v := os.join_path(tmp, 'matmult_${i}.v')
		os.write_file(src_py, snippet) or { panic(err) }
		mod := run_frontend(python, os.join_path(root, 'frontend', 'ast_dump.py'), src_py, '',
			'') or { panic(err) }
		mut t := new_transpiler()
		v_code := t.visit_module(mod)
		assert !v_code.contains('numeric_subtract'), v_code
		assert !v_code.contains('numeric_multiply'), v_code
		assert !v_code.contains('.as_float()'), v_code
		os.write_file(out_v, v_code) or { panic(err) }
		chk := os.exec([@VEXE, '-check', out_v])
		assert chk.exit_code != 0, 'expected compile failure for ${snippet}, got:\n${v_code}'
	}
}
