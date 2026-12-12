#version 450 core

in vec2 texCoord;
in vec2 lmCoord;
in vec4 vertColor;
in vec3 viewNormal;
in vec3 viewPos;

uniform sampler2D gtexture;
uniform float alphaTestRef;
uniform vec3 sunPosition;
uniform vec3 upPosition;

#include "/lib/lighting.glsl"

/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 fragColor;

void main() {
    vec4 baseColor = texture(gtexture, texCoord) * vertColor;
    if (baseColor.a < alphaTestRef) {
        discard;
    }

    Surface surface = initialSurface(baseColor, viewNormal, lmCoord);
    vec3 litColor =
        evaluateLighting(surface, viewPos, normalize(sunPosition), normalize(upPosition), 1.0);
    fragColor = vec4(litColor, baseColor.a);
}
