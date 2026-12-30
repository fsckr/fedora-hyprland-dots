#version 320 es
precision highp float;

// Universal CLOSE animation. Picks one of 5 effects per window using `seed`.
// MUST reach full transparency at progress == 1.0 (plugin pins snapshot alpha,
// so the shader alone removes the window). Uses window_rect so positional
// effects are correct on the monitor-sized close snapshot.
// @duration 0.45

in  vec2 v_texcoord;
out vec4 fragColor;
uniform sampler2D tex;
uniform float progress;    // 0 -> 1 across the animation
uniform float seed;
uniform vec4  window_rect; // sub-rect the closing view occupies in the snapshot

float rand(vec2 p) {
    return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);
}

void main() {
    vec2  local   = (v_texcoord - window_rect.xy) / window_rect.zw;
    int   variant = int(floor(seed * 5.0));   // 0..4
    vec4  src     = texture(tex, v_texcoord);
    float a       = 1.0;   // 1 = visible, must hit 0 at progress 1.0

    if (variant == 0) {
        // Noise dissolve out.
        float n = rand(local + seed);
        a = 1.0 - step(n, progress);
    } else if (variant == 1) {
        // Right-to-left wipe out.
        a = 1.0 - smoothstep(local.x - 0.15, local.x, progress);
    } else if (variant == 2) {
        // Radial collapse from edges inward.
        float d = distance(local, vec2(0.5)) * 1.4142;
        a = 1.0 - smoothstep(d - 0.25, d + 0.05, progress);
    } else if (variant == 3) {
        // Blinds sweeping closed.
        float ph = fract(local.y * 12.0);
        a = 1.0 - step(ph, progress);
        a *= 1.0 - smoothstep(0.85, 1.0, progress); // guarantee fully gone
    } else {
        // Plain fade out.
        a = 1.0 - progress;
    }

    fragColor = src * clamp(a, 0.0, 1.0);   // premultiplied
}
