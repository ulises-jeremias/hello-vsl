module main

import math
import vsl.fft

fn main() {
	n := 64
	mut signal := []f64{len: n, init: math.sin(2.0 * math.pi * 4.0 * f64(index) / f64(n)) +
		0.5 * math.sin(2.0 * math.pi * 12.0 * f64(index) / f64(n))}

	mut plan := fft.create_plan(signal) or { panic('failed to create FFT plan') }
	fft.forward_fft(plan, mut signal)

	// Decode real-packed FFT output: DC at [0], bin k in [2k-1, 2k], Nyquist at [n-1].
	mut peak_bin := 0
	mut peak_mag := math.abs(signal[0])
	for k in 1 .. n / 2 {
		re := signal[2 * k - 1]
		im := signal[2 * k]
		mag := math.hypot(re, im)
		if mag > peak_mag {
			peak_mag = mag
			peak_bin = k
		}
	}
	nyquist_mag := math.abs(signal[n - 1])
	if nyquist_mag > peak_mag {
		peak_mag = nyquist_mag
		peak_bin = n / 2
	}
	assert peak_bin == 4
	assert peak_mag > 30.0
	println('FFT samples=${n}, peak bin=${peak_bin}, peak magnitude=${peak_mag:.4f}')
}
