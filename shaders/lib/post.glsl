#ifndef ALETHIA_LIB_POST_GLSL
#define ALETHIA_LIB_POST_GLSL

#include "/lib/post/gamma.glsl"
#include "/lib/post/tonemap.glsl"

vec3 applyPostProcessing(vec3 color, vec2 uv) {
    color = applyToneMap(color, uv);
    color = applyGamma(color, uv);
    return color;
}

#endif // ALETHIA_LIB_POST_GLSL
