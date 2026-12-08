#version 450 core

in vec3 viewPos;
in vec4 vertColor;

uniform vec3 upPosition;
uniform vec3 skyColor;
uniform vec3 fogColor;
uniform int renderStage;

#include "/lib/atmosphere.glsl"

layout(location = 0) out vec4 fragColor;

void main() {
#ifdef MC_RENDER_STAGE_STARS
    if (renderStage == MC_RENDER_STAGE_STARS) {
        fragColor = vec4(pow(max(vertColor.rgb, vec3(0.0)), vec3(2.2)) * 2.0, vertColor.a);
        return;
    }
#endif

    vec3 sky = evaluateSky(viewPos, upPosition, skyColor, fogColor);
    fragColor = vec4(sky, 1.0);
}
