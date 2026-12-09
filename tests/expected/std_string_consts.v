module main

// TODO(py2v): no V equivalent for import string
// Provide one in python_to_v_import (types.v) or port the module.

fn main_func() {
	println('ABCDEFGHIJKLMNOPQRSTUVWXYZ')
	println('abcdefghijklmnopqrstuvwxyz')
	println('abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ')
	println('0123456789')
	println('!\"#$%&\'()*+,-./:;<=>?@[\\]^_`{|}~')
	println('abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ')
	println('0123456789')
	println((if 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'.contains('Q') { 'True' } else { 'False' }).str() + ' ' + (if 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'.contains('q') {
		'True'
	} else {
		'False'
	}).str())
	println((if '0123456789'.contains('7') { 'True' } else { 'False' }).str() + ' ' + (if '!\"#$%&\'()*+,-./:;<=>?@[\\]^_`{|}~'.contains('!') {
		'True'
	} else {
		'False'
	}).str())
	println('!\"#$%&\'()*+,-./:;<=>?@[\\]^_`{|}~'.len_utf8())
}

fn main() {
	main_func()
}
