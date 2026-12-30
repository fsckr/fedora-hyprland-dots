#version 320 es
precision highp float;

// Subtly dims a window while it is NOT focused. Full brightness when focused.
// No `time` uniform -> no continuous redraw, so this is cheap.

in  vec2 v_texcoord;
out vec4 fragColor;
uniform sampler2D tex;
uniform float is_active;

void main() {
    vec4 src = texture(tex, v_texcoord);
    // Only scale rgb (premultiplied); leave alpha alone so popups/corners stay correct.
    src.rgb *= mix(0.72, 1.0, is_active);
    fragColor = src;
}
