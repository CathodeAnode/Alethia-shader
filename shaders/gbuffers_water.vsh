#version 450 core

in vec3 vaPosition;
in vec2 vaUV0;
in ivec2 vaUV2;
in vec4 vaColor;
in vec3 vaNormal;

uniform vec3 chunkOffset;
uniform mat4 modelViewMatrix;
uniform mat4 projectionMatrix;
uniform mat4 textureMatrix;
uniform mat3 normalMatrix;

out vec2 texCoord;
out vec2 lmCoord;
out vec4 vertColor;
out vec3 viewNormal;
out vec3 viewPos;

void main() {
    texCoord = (textureMatrix * vec4(vaUV0, 0.0, 1.0)).xy;
    lmCoord = clamp(vec2(vaUV2) / 240.0, 0.0, 1.0);
    vertColor = vaColor;
    viewNormal = normalize(normalMatrix * vaNormal);

    vec4 viewPos4 = modelViewMatrix * vec4(vaPosition + chunkOffset, 1.0);
    viewPos = viewPos4.xyz;
    gl_Position = projectionMatrix * viewPos4;
}
