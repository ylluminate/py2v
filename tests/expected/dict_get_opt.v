module main

pub struct Store {
pub mut:
	prefix string
}

fn (mut self Store) init() {
	self.prefix = 'item-'
}

fn (self Store) get(key string) string {
	return self.prefix + key
}

pub fn py2v_new_store() Store {
	mut py2v_instance := Store{}
	py2v_instance.init()
	return py2v_instance
}

pub struct Cache {
pub mut:
	data map[string]int
}

fn (mut self Cache) init() {
	self.data = map[string]int{
		'zero': 0
	}
}

fn (self Cache) contains(k string) bool {
	return py2v_map_get_opt1(self.data, k) != none
}

fn (self Cache) missing_default(k string) bool {
	return py2v_map_get_opt1(self.data, k) == none
}

fn (self Cache) read_or(k string) int {
	return self.data[k] or { 99 }
}

pub fn py2v_new_cache() Cache {
	mut py2v_instance := Cache{}
	py2v_instance.init()
	return py2v_instance
}

fn lookup(d map[string]int, key string) string {
	val := py2v_map_get_opt1(d, key)
	if val == none {
		return 'missing'
	} else {
		return 'found ' + val.str()
	}
}

fn describe(d map[string]int, key string) string {
	val := py2v_map_get_opt1(d, key)
	if val != none {
		return key + '=' + val.str()
	}
	return key + ' absent'
}

fn main_func() {
	d := map[string]int{
		'present': 5
		'zero':    0
	}
	println(if py2v_map_get_opt1(d, 'present') != none { 'True' } else { 'False' })
	println(if py2v_map_get_opt1(d, 'missing') == none { 'True' } else { 'False' })
	zero := py2v_map_get_opt1(d, 'zero')
	println(if zero != none { 'True' } else { 'False' })
	if zero != none {
		println(if zero == 0 { 'True' } else { 'False' })
	}
	println(if py2v_map_get_opt1(d, 'missing') == none { 'True' } else { 'False' })
	println(if (d['missing'] or { 42 }) == 42 { 'True' } else { 'False' })
	println(d['present'] or { 42 })
	println(lookup(d, 'present'))
	println(lookup(d, 'zero'))
	println(lookup(d, 'missing'))
	println(describe(d, 'zero'))
	println(describe(d, 'nope'))
	names := map[string]string{
		'x':     'ex'
		'empty': ''
	}
	println(if py2v_map_get_opt1(names, 'x') != none { 'True' } else { 'False' })
	println(if py2v_map_get_opt1(names, 'empty') != none { 'True' } else { 'False' })
	println(if py2v_map_get_opt1(names, 'y') == none { 'True' } else { 'False' })
	println(names['y'] or { 'why' })
	s := py2v_new_store()
	println(s.get('a'))
	c := py2v_new_cache()
	println([(if c.contains('zero') { 'True' } else { 'False' }).str(),
		(if c.contains('missing') { 'True' } else { 'False' }).str()].join(' '))
	println([(if c.missing_default('zero') { 'True' } else { 'False' }).str(),
		(if c.missing_default('missing') { 'True' } else { 'False' }).str()].join(' '))
	println([(c.read_or('zero')).str(), (c.read_or('missing')).str()].join(' '))
	println([
		(if py2v_map_get_opt1(c.data, 'zero') != none { 'True' } else { 'False' }).str(),
		(if py2v_map_get_opt1(c.data, 'missing') == none { 'True' } else { 'False' }).str(),
	].join(' '))
}

fn py2v_map_get_opt1[K, V](m map[K]V, key K) ?V {
	if key in m {
		return m[key]
	}
	return none
}

fn main() {
	main_func()
}
