module pyrt

// Deliberately monomorphic: generic V map-return helpers can miscompile
// when nested in generated print, conversion and expression contexts.
// defaultdict_get_int reads a key, inserting the default.
pub fn defaultdict_get_int(mut values map[string]int, key string) int {
	if key !in values { values[key] = 0 }
	return values[key]
}

// defaultdict_get_string reads a key, inserting the default.
pub fn defaultdict_get_string(mut values map[string]string, key string) string {
	if key !in values { values[key] = '' }
	return values[key]
}

// defaultdict_get_float reads a key, inserting the default.
pub fn defaultdict_get_float(mut values map[string]f64, key string) f64 {
	if key !in values { values[key] = 0.0 }
	return values[key]
}

// defaultdict_get_bool reads a key, inserting the default.
pub fn defaultdict_get_bool(mut values map[string]bool, key string) bool {
	if key !in values { values[key] = false }
	return values[key]
}

// defaultdict_get_int_list reads a key, inserting the default.
pub fn defaultdict_get_int_list(mut values map[string][]int, key string) []int {
	if key !in values { values[key] = []int{} }
	return values[key]
}

// defaultdict_get_string_list reads a key, inserting the default.
pub fn defaultdict_get_string_list(mut values map[string][]string, key string) []string {
	if key !in values { values[key] = []string{} }
	return values[key]
}

// defaultdict_repr is CPython's repr of a defaultdict held as a native map.
pub fn defaultdict_repr[T](factory string, values map[string]T) string {
	parts := values.keys().map('${quote_string(it)}: ${repr(box(values[it]))}')
	return "defaultdict(<class '${factory}'>, {${parts.join(', ')}})"
}
