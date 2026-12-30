#version 320 es
precision highp float;

// Reading mode: warm/sepia tone + reduced blue light, easier on the eyes.
// Static (no time), so it costs one pass only when the window redraws.

in  vec2 v_texcoord;
out vec4 fragColor;
uniform sampler2D tex;

void main() {
    vec4 src = texture(tex, v_texcoord);

    // src is premultiplied; work on straight color then re-premultiply.
    float a = max(src.a, 1e-4);
    vec3  c = src.rgb / a;

    // Warm the image: lift reds, cut blues a touch.
    c.r = min(c.r * 1.06 + 0.02, 1.0);
    c.b = c.b * 0.82;

    // Gentle contrast toward a paper-white point.
    c = mix(vec3(0.96, 0.93, 0.86), c, 0.88);

    fragColor = vec4(c * a, src.a);
}
