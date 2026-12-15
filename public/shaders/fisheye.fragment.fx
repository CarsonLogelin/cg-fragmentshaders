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
    vec2 texture_coordinates = vec2(model_uv.x * 2.0 - 1.0, model_uv.y * 2.0 - 1.0);
    float theta = atan(texture_coordinates.y, texture_coordinates.x);
    float radius = pow(length(texture_coordinates), 1.5);
    texture_coordinates = vec2(radius * cos(theta), radius * sin(theta)); 
    texture_coordinates = vec2(0.5 * (texture_coordinates.x + 1.0), 0.5 * (texture_coordinates.y + 1.0)); 
    FragColor = texture(image, texture_coordinates);
}
