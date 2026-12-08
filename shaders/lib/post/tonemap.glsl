#ifndef ALETHIA_LIB_POST_TONEMAP_GLSL
#define ALETHIA_LIB_POST_TONEMAP_GLSL

vec3 applyToneMap(vec3 color, vec2 uv) {
    return color / (color + vec3(1.0));
}

#endif // ALETHIA_LIB_POST_TONEMAP_GLSL
