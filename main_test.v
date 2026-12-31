module main

import math

fn test_central_derivative_pow_function() {
	expected := 1.5 * math.sqrt(2.0)
	result, abserr := central_derivative_at(2.0, 1e-8)
	assert math.abs(result - expected) < 1e-4
	assert abserr < 1e-4
}

fn test_forward_derivative_pow_function_at_zero() {
	result, abserr := forward_derivative_at(0.0, 1e-8)
	assert math.abs(result - 0.0) < 1e-4
	assert abserr < 1e-4
}
