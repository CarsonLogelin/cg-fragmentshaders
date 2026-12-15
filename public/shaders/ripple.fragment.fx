#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;
uniform float time;

// Output
out vec4 FragColor;

void main() {
    // Color
    vec2 texture_coordinates = vec2(model_uv.x * 2.0 - 1.0, model_uv.y * 2.0 - 1.0);
    float radius = length(texture_coordinates);
    //float radius = abs(sqrt(pow(texture_coordinates.x, 2.0) + pow(texture_coordinates.y, 2.0)));
    float time_calc = sin(radius * 30.0 - time * 5.0) + 0.5;
    vec2 texture_offset = vec2(texture_coordinates.x * time_calc / 60.0, texture_coordinates.y * time_calc / 60.0);
    vec2 final_coordinates = model_uv + texture_offset;
    FragColor = texture(image, final_coordinates);
}
