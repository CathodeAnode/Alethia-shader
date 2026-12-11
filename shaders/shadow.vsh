#version 450 core

#include "/lib/util/space.glsl"

in vec3 vaPosition;
in vec2 vaUV0;
in vec4 vaColor;

uniform vec3 chunkOffset;
uniform mat4 modelViewMatrix;
uniform mat4 projectionMatrix;
uniform mat4 textureMatrix;

out vec2 texCoord;
out vec4 vertColor;

void main() {
    texCoord = (textureMatrix * vec4(vaUV0, 0.0, 1.0)).xy;
    vertColor = vaColor;

    vec4 shadowClip = projectionMatrix * (modelViewMatrix * vec4(vaPosition + chunkOffset, 1.0));
    gl_Position = vec4(distortShadowClipPos(shadowClip.xyz / shadowClip.w), 1.0);
}
