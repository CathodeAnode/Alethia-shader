#version 450 core

/*
const int colortex0Format = RGBA16F;
const int colortex1Format = RGBA16F;
*/

in vec2 texCoord;

uniform sampler2D colortex1;
uniform sampler2D colortex2;
uniform sampler2D depthtex0;

#include "/lib/lighting/ao.glsl"
#include "/lib/util/space.glsl"

/* RENDERTARGETS: 2 */
layout(location = 0) out vec4 outLightmapAo;

void main() {
    vec2 lmCoord = texture(colortex2, texCoord).xy;
    float depth = texture(depthtex0, texCoord).r;
    if (depth >= 1.0) {
        outLightmapAo = vec4(lmCoord, 1.0, 1.0);
        return;
    }

    vec3 viewPos = screenToViewPos(texCoord, depth);
    vec3 viewNormal = normalize(texture(colortex1, texCoord).xyz * 2.0 - 1.0);
    float ao = computeSSAO(viewPos, viewNormal, depthtex0);

    outLightmapAo = vec4(lmCoord, ao, 1.0);
}
