shader_type canvas_item;

uniform float wave_speed = 0.6;
uniform float wave_scale = 0.15;
uniform float strength = 0.12;

varying vec2 world_pos;

void vertex() {
	world_pos = (MODEL_MATRIX * vec4(VERTEX, 0.0, 1.0)).xy;
}

void fragment() {
	COLOR = texture(TEXTURE, UV);
	COLOR.rgb += sin((world_pos.x - world_pos.y) * wave_scale * 0.7 - TIME * wave_speed * 0.6) * strength * 0.5;
}