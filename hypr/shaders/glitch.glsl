#version 320 es
precision highp float;

// Animated chromatic-aberration glitch. Uses `time`, so it forces continuous
// redraw on the windows it applies to. Cheapest when tagged +shader_inactive:
// so it only runs on unfocused windows.

in  vec2 v_texcoord;
out vec4 fragColor;
uniform sampler2D tex;
uniform float time;
uniform vec2  surface_size;

float rand(vec2 p) {
    return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);
}

void main() {
    vec2 uv = v_texcoord;

    // Occasional horizontal tear lines that drift over time.
    float line   = floor(uv.y * surface_size.y / 3.0);
    float jitter = step(0.985, rand(vec2(line, floor(time * 12.0))));
    uv.x += jitter * (rand(vec2(line, time)) - 0.5) * 0.04;

    // RGB split whose magnitude wobbles gently.
    float amt = (0.0015 + 0.0015 * sin(time * 3.0)) + jitter * 0.006;
    float r = texture(tex, uv + vec2(amt, 0.0)).r;
    vec4  g = texture(tex, uv);
    float b = texture(tex, uv - vec2(amt, 0.0)).b;

    fragColor = vec4(r, g.g, b, g.a);
}
