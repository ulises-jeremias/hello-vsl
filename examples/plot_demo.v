module main

import math
import os
import vsl.plot

fn main() {
	xs := []f64{len: 25, init: f64(index) * 0.25}
	ys := xs.map(math.sin(it))

	mut plt := plot.Plot.new()
	plt.scatter(
		x:    xs
		y:    ys
		mode: 'lines+markers'
		name: 'sin(x)'
	)
	plt.layout(title: 'VSL Sine Wave Demo')

	if '--show' in os.args {
		plt.show()!
		return
	}

	script_tag := plt.get_plotly_script('vsl-chart')
	assert script_tag.content.contains('Plotly.newPlot')
	assert script_tag.content.contains('VSL Sine Wave Demo')
	println('Generated Plotly chart script (${script_tag.content.len} bytes). Pass --show to open in a browser.')
}
