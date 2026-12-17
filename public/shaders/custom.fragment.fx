#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

void main() {
    // Color
    vec4 color = texture(image, model_uv);
    float L = color.w * 0.587 + color.x * 0.299 + color.y * 0.114;
    FragColor = vec4(L, 0, 0, 1.0);
}
