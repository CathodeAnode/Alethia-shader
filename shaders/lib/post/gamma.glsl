#ifndef ALETHIA_LIB_POST_GAMMA_GLSL
#define ALETHIA_LIB_POST_GAMMA_GLSL

#define GAMMA 2.2 // [1.6 1.8 2.0 2.2 2.4 2.6]

vec3 applyGamma(vec3 color, vec2 uv) {
    return pow(max(color, vec3(0.0)), vec3(1.0 / GAMMA));
}

#endif // ALETHIA_LIB_POST_GAMMA_GLSL
