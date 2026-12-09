#ifndef ALETHIA_LIB_LIGHTING_SHADOWS_GLSL
#define ALETHIA_LIB_LIGHTING_SHADOWS_GLSL

const int shadowMapResolution = 1024;
const float shadowDistance = 128.0;
const bool shadowtex0Nearest = true;

uniform mat4 gbufferModelViewInverse;
uniform mat4 shadowModelView;
uniform mat4 shadowProjection;
uniform sampler2D shadowtex0;

float computeShadows(vec3 viewPos) {
    vec4 cameraPos = gbufferModelViewInverse * vec4(viewPos, 1.0);
    vec4 shadowClip = shadowProjection * (shadowModelView * cameraPos);
    vec3 shadowPos = (shadowClip.xyz / shadowClip.w) * 0.5 + 0.5;

    if (shadowPos.x < 0.0 || shadowPos.x > 1.0 ||
        shadowPos.y < 0.0 || shadowPos.y > 1.0 ||
        shadowPos.z < 0.0 || shadowPos.z > 1.0) {
        return 1.0;
    }

    float mapDepth = texture(shadowtex0, shadowPos.xy).r;
    return (shadowPos.z - 0.0008 < mapDepth) ? 1.0 : 0.0;
}

#endif // ALETHIA_LIB_LIGHTING_SHADOWS_GLSL
