shader_type canvas_item;

uniform float radius : hint_range(0.0, 1.5) = 1.5;
uniform vec2 center = vec2(0.5, 0.5);
uniform vec2 aspect_ratio = vec2(1.777, 1.0);

void fragment() {
    vec2 uv = (UV - center) * aspect_ratio;
    float dist = length(uv);
    if (dist > radius) {
        COLOR = vec4(0.0, 0.0, 0.0, 1.0);
    } else {
        COLOR = vec4(0.0, 0.0, 0.0, 0.0);
    }
}