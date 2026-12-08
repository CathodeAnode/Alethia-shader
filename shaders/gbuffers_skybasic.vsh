#version 450 core

in vec3 vaPosition;
in vec4 vaColor;

uniform mat4 modelViewMatrix;
uniform mat4 projectionMatrix;

out vec3 viewPos;
out vec4 vertColor;

void main() {
    vec4 pos = modelViewMatrix * vec4(vaPosition, 1.0);
    viewPos = pos.xyz;
    vertColor = vaColor;
    gl_Position = projectionMatrix * pos;
}
