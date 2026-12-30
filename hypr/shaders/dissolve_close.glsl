#version 320 es
precision highp float;

// One-shot close animation: dissolve out to noise, radially from the center.
// MUST reach full transparency at progress == 1.0 (plugin pins snapshot alpha).
// @duration 0.4

in  vec2 v_texcoord;
out vec4 fragColor;
uniform sampler2D tex;
uniform float progress;    // 0 -> 1 across the animation
uniform float seed;
uniform vec4  window_rect; // (0,0,1,1) for windows; sub-rect during close snapshot

void main() {
    // Map to 0..1 across the view itself, correct on the monitor-sized close snapshot.
    vec2 local = (v_texcoord - window_rect.xy) / window_rect.zw;

    float n = fract(sin(dot(local + seed, vec2(12.9898, 78.233))) * 43758.5453);
    float d = distance(local, vec2(0.5)) * 1.4142;   // 0 center -> 1 corner

    // Fade from center outward, perturbed by noise, fully gone at progress 1.
    float a = 1.0 - smoothstep(d - 0.25, d + n * 0.15, progress);

    vec4 src = texture(tex, v_texcoord);
    fragColor = src * a;   // premultiplied
}
