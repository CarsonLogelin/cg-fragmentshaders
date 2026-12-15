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
    color.w = round(color.w * 4.0) / 4.0;
    color.x = round(color.x * 4.0) / 4.0;
    color.y = round(color.y * 4.0) / 4.0;
    FragColor = color;
}
