#ifndef ALETHIA_LIB_UTIL_SPACE_GLSL
#define ALETHIA_LIB_UTIL_SPACE_GLSL

const float SHADOW_DISTORTION_BIAS = 0.75;

uniform mat4 gbufferModelViewInverse;

vec3 viewToPlayerPos(vec3 viewPos) {
    return (gbufferModelViewInverse * vec4(viewPos, 1.0)).xyz;
}

vec3 viewToPlayerDir(vec3 viewDir) {
    return mat3(gbufferModelViewInverse) * viewDir;
}

vec2 ndcToUv(vec2 ndc) {
    return ndc * 0.5 + 0.5;
}

vec3 ndcToUv(vec3 ndc) {
    return ndc * 0.5 + 0.5;
}

vec2 uvToNdc(vec2 uv) {
    return uv * 2.0 - 1.0;
}

float getShadowDistortionFactor(vec2 clipPos) {
    float dist = length(clipPos);
    return mix(1.0, dist, SHADOW_DISTORTION_BIAS);
}

vec3 distortShadowClipPos(vec3 clipPos) {
    float factor = getShadowDistortionFactor(clipPos.xy);
    return vec3(clipPos.xy / factor, clipPos.z * 0.5);
}

#endif // ALETHIA_LIB_UTIL_SPACE_GLSL
