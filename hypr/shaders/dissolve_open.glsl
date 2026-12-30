#version 320 es
precision highp float;

// One-shot open animation: dissolve in from noise.
// @duration 0.4

in  vec2 v_texcoord;
out vec4 fragColor;
uniform sampler2D tex;
uniform float progress;   // 0 -> 1 across the animation
uniform float seed;       // stable per-window random

void main() {
    float n = fract(sin(dot(v_texcoord + seed, vec2(12.9898, 78.233))) * 43758.5453);
    vec4 src = texture(tex, v_texcoord);
    // Reveal more of the window as progress climbs; src is premultiplied so
    // scaling the whole vec4 is correct.
    fragColor = src * step(n, progress);
}
