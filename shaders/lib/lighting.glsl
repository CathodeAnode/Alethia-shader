#ifndef ALETHIA_LIB_LIGHTING_GLSL
#define ALETHIA_LIB_LIGHTING_GLSL

#include "/lib/lighting/surface.glsl"
#include "/lib/lighting/ambient.glsl"
#include "/lib/lighting/sun.glsl"
#include "/lib/lighting/blocklight.glsl"

vec3 evaluateLighting(Surface s, vec3 sunDir) {
    vec3 totalLight = computeAmbient(s)
                    + computeSunLight(s, sunDir)
                    + computeBlockLight(s);
    return s.albedo * totalLight;
}

#endif // ALETHIA_LIB_LIGHTING_GLSL
