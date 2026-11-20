shader_type canvas_item;

// noise texture
uniform sampler2D noise_texture: repeat_enable, filter_nearest;
//fog density
uniform float density: hint_range(0.0, 1.0) = 0.75;
//fog speed
uniform vec2 speed = vec2(2,1);

void fragment() {
	//fog movement
	vec2 uv = UV + speed * TIME;
	// sampling the noise texture
	float noise = texture(noise_texture,UV).r;
	//converting the noise form 0.0 1.0 range to -1.0 1.0 range and clamp it between 0.0 1.0 again
	float fog = clamp(noise * 2.0 - 1.0,0.0,1.0);
	// aply fog effect
	COLOR.a=fog * density;
}
