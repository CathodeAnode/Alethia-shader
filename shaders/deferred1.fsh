#version 450 core

in vec2 texCoord;

uniform sampler2D colortex0;
uniform sampler2D colortex1;
uniform sampler2D colortex2;
uniform sampler2D depthtex0;
uniform vec3 sunPosition;
uniform vec3 upPosition;

#include "/lib/lighting.glsl"
#include "/lib/lighting/ao.glsl"
#include "/lib/util/space.glsl"

/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 fragColor;

void main() {
    vec4 baseColor = texture(colortex0, texCoord);
    float depth = texture(depthtex0, texCoord).r;
    if (depth >= 1.0) {
        fragColor = baseColor;
        return;
    }

    vec3 viewPos = screenToViewPos(texCoord, depth);
    vec3 viewNormal = normalize(texture(colortex1, texCoord).xyz * 2.0 - 1.0);
    vec2 lmCoord = texture(colortex2, texCoord).xy;

    Surface surface = initialSurface(baseColor, viewNormal, lmCoord);
    float ao = blurSSAO(texCoord, viewPos, surface.normal, colortex2, colortex1, depthtex0);
    vec3 litColor =
        evaluateLighting(surface, viewPos, normalize(sunPosition), normalize(upPosition), ao);

    fragColor = vec4(litColor, baseColor.a);
}
