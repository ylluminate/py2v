module main

fn main() {
	ints := [1, 2]
	println(py2v_unsupported_starred_list_element('a list of int and f64 items holds mixed Python types'))
	println(py2v_unsupported_starred_list_element('a list of int and []int items holds mixed Python types'))
	println(py2v_unsupported_starred_list_element('a starred str unpacks into a list of its characters'))
}
