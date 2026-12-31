module main

import math
import vsl.quaternion

fn rotate_point(q quaternion.Quaternion, px f64, py f64, pz f64) (f64, f64, f64) {
	p := quaternion.quaternion(0.0, px, py, pz)
	rotated := q.multiply(p).multiply(q.conjugate())
	return rotated.x, rotated.y, rotated.z
}

fn main() {
	// Rotate (1, 0, 0) by 90 degrees around the Z axis -> (0, 1, 0)
	q := quaternion.from_axis_anglef3(math.pi / 2.0, 0.0, 0.0, 1.0)
	x, y, z := rotate_point(q, 1.0, 0.0, 0.0)
	assert math.abs(q.abs() - 1.0) < 1e-12
	assert math.abs(x - 0.0) < 1e-12
	assert math.abs(y - 1.0) < 1e-12
	assert math.abs(z - 0.0) < 1e-12
	println('Rotated (1, 0, 0) by 90 deg around Z -> (${x:.4f}, ${y:.4f}, ${z:.4f})')
}
