module pyrt

// defaultdict_repr is CPython's repr of a defaultdict held as a native map.
pub fn defaultdict_repr[T](factory string, values map[string]T) string {
	parts := values.keys().map('${quote_string(it)}: ${repr(box(values[it]))}')
	return "defaultdict(<class '${factory}'>, {${parts.join(', ')}})"
}
