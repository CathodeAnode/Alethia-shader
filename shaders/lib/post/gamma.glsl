#ifndef ALETHIA_LIB_POST_GAMMA_GLSL
#define ALETHIA_LIB_POST_GAMMA_GLSL

vec3 applyGamma(vec3 color, vec2 uv) {
    return pow(max(color, vec3(0.0)), vec3(1.0 / 2.2));
}

#endif // ALETHIA_LIB_POST_GAMMA_GLSL
