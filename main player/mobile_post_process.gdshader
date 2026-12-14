shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, filter_linear_mipmap;
uniform float vignette_intensity = 0.075;
uniform float vignette_opacity = 1.0;
uniform float posterization_levels = 15.0;

float vignette_value(vec2 uv) {
	uv *= 1.0 - uv;
	return pow(uv.x * uv.y * 15.0, vignette_intensity * vignette_opacity);
}

void fragment() {
	vec3 color = texture(screen_texture, SCREEN_UV).rgb;
	color *= vignette_value(UV);
	color = floor(color * posterization_levels) / posterization_levels;
	COLOR = vec4(color, 1.0);
}
