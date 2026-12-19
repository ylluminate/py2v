module main

pub struct Cache {
pub mut:
	store map[string]int
}

fn (mut self Cache) init() {
	self.store = map[string]int{}
}

fn (mut self Cache) remember(k string, v_ int) int {
	return py2v_map_setdefault1[string, int](mut self.store, k, v_)
}

pub fn py2v_new_cache() Cache {
	mut py2v_instance := Cache{}
	py2v_instance.init()
	return py2v_instance
}

pub struct Registry {
pub mut:
	calls int
}

fn (mut self Registry) init() {
	self.calls = 0
}

fn (mut self Registry) setdefault(k string, v_ int) int {
	self.calls += 1
	return k.len_utf8() + v_
}

pub fn py2v_new_registry() Registry {
	mut py2v_instance := Registry{}
	py2v_instance.init()
	return py2v_instance
}

pub struct ListRegistry {
pub mut:
	calls int
}

fn (mut self ListRegistry) init() {
	self.calls = 0
}

fn (mut self ListRegistry) setdefault(k string, values []int) int {
	self.calls += 1
	return k.len_utf8() + values.len
}

pub fn py2v_new_list_registry() ListRegistry {
	mut py2v_instance := ListRegistry{}
	py2v_instance.init()
	return py2v_instance
}

fn ensure(mut d map[string]int, k string, v_ int) int {
	return py2v_map_setdefault1[string, int](mut d, k, v_)
}

fn main_func() {
	mut counts := map[string]int{
		'zero': 0
	}
	println(py2v_map_setdefault1[string, int](mut counts, 'a', 5))
	println(py2v_map_setdefault1[string, int](mut counts, 'a', 9))
	println(py2v_map_setdefault1[string, int](mut counts, 'zero', 7))
	println([(counts['a'] or { -1 }).str(), (counts['zero'] or { -1 }).str(), (counts.len).str()].join(' '))
	mut names := map[int]string{
		1: ''
	}
	println('[' + py2v_map_setdefault1[int, string](mut names, 1, 'one') + ']')
	println(py2v_map_setdefault1[int, string](mut names, 2, 'two'))
	println((names.len).str() + ' ' + (names[2] or { '?' }).str())
	mut flags := map[string]bool{
		'off': false
	}
	println(if py2v_map_setdefault1[string, bool](mut flags, 'off', true) {
		'True'
	} else {
		'False'
	})
	mut groups := map[string][]int{}
	py2v_map_setdefault1[string, []int](mut groups, 'g', [1, 2])
	py2v_map_setdefault1[string, []int](mut groups, 'g', [3])
	println(groups['g'] or { [0] })
	mut scores := map[string]int{}
	println(ensure(mut scores, 'x', 3))
	println(ensure(mut scores, 'x', 4))
	println([(scores['x'] or { -1 }).str(), (scores.len).str()].join(' '))
	mut cache := py2v_new_cache()
	println(cache.remember('k', 1))
	println(cache.remember('k', 2))
	println(cache.store.len)
	mut direct := py2v_new_cache()
	println([(py2v_map_setdefault1[string, int](mut direct.store, 'x', 1)).str(),
		(py2v_map_setdefault1[string, int](mut direct.store, 'x', 9)).str(), (direct.store.len).str()].join(' '))
	mut reg := py2v_new_registry()
	println(reg.setdefault('abc', 1))
	println(reg.calls)
	mut lists := py2v_new_list_registry()
	println(lists.setdefault('abc', [1, 2]))
	println(lists.calls)
}

fn py2v_map_setdefault1[K, V](mut items map[K]V, key K, default_val V) V {
	if key !in items {
		items[key] = default_val
	}
	return items[key]
}

fn main() {
	main_func()
}
