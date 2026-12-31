module main

import math
import vsl.la

fn main() {
	mut entries := la.Triplet.new[f64](3, 3, 4)
	entries.put(0, 0, 2.0)!
	entries.put(1, 0, 3.0)!
	entries.put(1, 1, 1.0)!
	entries.put(2, 2, 4.0)!

	matrix := entries.to_csr()!
	vec := [1.0, 2.0, 3.0]
	result := matrix.matvec(vec)!

	expected := [2.0, 5.0, 12.0]
	for i, v in expected {
		assert math.abs(result[i] - v) < 1e-12
	}
	println('CSR matvec([1, 2, 3]) = ${result}')
}
