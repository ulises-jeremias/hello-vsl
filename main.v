module main

import math
import vsl.deriv
import vsl.func

fn pow_function(x f64, _ []f64) f64 {
	return math.pow(x, 1.5)
}

fn central_derivative_at(x f64, h f64) (f64, f64) {
	f := func.Fn.new(f: pow_function)
	return deriv.central(f, x, h)
}

fn forward_derivative_at(x f64, h f64) (f64, f64) {
	f := func.Fn.new(f: pow_function)
	return deriv.forward(f, x, h)
}

fn main() {
	println('f(x) = x^(3/2)')
	mut expected := 1.5 * math.sqrt(2.0)
	mut result, mut abserr := central_derivative_at(2.0, 1e-8)
	println('x = 2.0')
	println("f'(x) = ${result} +/- ${abserr}")
	println('exact = ${expected}')
	expected = 0.0
	result, abserr = forward_derivative_at(0.0, 1e-8)
	println('x = 0.0')
	println("f'(x) = ${result} +/- ${abserr}")
	println('exact = ${expected}')
}
