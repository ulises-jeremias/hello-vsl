module main

import math
import vsl.fft

fn main() {
	n := 64
	mut signal := []f64{len: n, init: math.sin(2.0 * math.pi * 4.0 * f64(index) / f64(n)) +
		0.5 * math.sin(2.0 * math.pi * 12.0 * f64(index) / f64(n))}

	mut plan := fft.create_plan(signal) or { panic('failed to create FFT plan') }
	fft.forward_fft(plan, mut signal)

	mut peak_idx := 0
	mut peak_val := 0.0
	for i, val in signal {
		mag := math.abs(val)
		if mag > peak_val {
			peak_val = mag
			peak_idx = i
		}
	}
	assert peak_val > 1.0
	println('FFT samples=${n}, peak bin=${peak_idx}, peak magnitude=${peak_val:.4f}')
}
