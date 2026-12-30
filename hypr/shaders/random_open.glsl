#version 320 es
precision highp float;

// Universal OPEN animation. Picks one of 5 effects per window using `seed`
// (stable per-window random 0..1), so every window opens differently.
// Driven by `progress` (0->1), so it only runs during the open animation.
// @duration 0.45

in  vec2 v_texcoord;
out vec4 fragColor;
uniform sampler2D tex;
uniform float progress;    // 0 -> 1 across the animation
uniform float seed;        // stable per-window random
uniform vec4  window_rect; // (0,0,1,1) for an opening window

float rand(vec2 p) {
    return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);
}

void main() {
    vec2  local   = (v_texcoord - window_rect.xy) / window_rect.zw;
    int   variant = int(floor(seed * 5.0));   // 0..4
    vec4  src     = texture(tex, v_texcoord);
    float a       = 1.0;

    if (variant == 0) {
        // Noise dissolve in.
        float n = rand(local + seed);
        a = step(n, progress);
    } else if (variant == 1) {
        // Left-to-right wipe with a soft edge.
        a = smoothstep(local.x - 0.15, local.x, progress);
    } else if (variant == 2) {
        // Radial reveal from the center out.
        float d = distance(local, vec2(0.5)) * 1.4142;
        a = smoothstep(d - 0.15, d, progress);
    } else if (variant == 3) {
        // Horizontal blinds sweeping in.
        float ph = fract(local.y * 12.0);
        a = step(ph, progress) * smoothstep(0.0, 0.12, progress);
    } else {
        // Plain fade.
        a = progress;
    }

    fragColor = src * a;   // src is premultiplied, so scaling the vec4 is correct
}
