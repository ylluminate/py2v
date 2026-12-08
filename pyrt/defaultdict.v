module pyrt

// Deliberately monomorphic: generic V map-return helpers can miscompile
// when nested in generated print, conversion and expression contexts.
pub fn defaultdict_get_int(mut values map[string]int, key string) int {
	if key !in values { values[key] = 0 }
	return values[key]
}

pub fn defaultdict_get_string(mut values map[string]string, key string) string {
	if key !in values { values[key] = '' }
	return values[key]
}

pub fn defaultdict_get_float(mut values map[string]f64, key string) f64 {
	if key !in values { values[key] = 0.0 }
	return values[key]
}

pub fn defaultdict_get_bool(mut values map[string]bool, key string) bool {
	if key !in values { values[key] = false }
	return values[key]
}

pub fn defaultdict_get_int_list(mut values map[string][]int, key string) []int {
	if key !in values { values[key] = []int{} }
	return values[key]
}

pub fn defaultdict_get_string_list(mut values map[string][]string, key string) []string {
	if key !in values { values[key] = []string{} }
	return values[key]
}
