#ifndef ALETHIA_LIB_LIGHTING_BLOCKLIGHT_GLSL
#define ALETHIA_LIB_LIGHTING_BLOCKLIGHT_GLSL

#include "/lib/lighting/surface.glsl"

vec3 computeBlockLight(Surface s) {
    float falloff = pow(s.lightmap.x, 2.2);
    vec3 lightColor = vec3(1.0, 0.62, 0.28) * 1.6;
    return lightColor * falloff;
}

#endif // ALETHIA_LIB_LIGHTING_BLOCKLIGHT_GLSL
