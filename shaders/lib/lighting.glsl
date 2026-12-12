#ifndef ALETHIA_LIB_LIGHTING_GLSL
#define ALETHIA_LIB_LIGHTING_GLSL

#include "/lib/lighting/ambient.glsl"
#include "/lib/lighting/blocklight.glsl"
#include "/lib/lighting/shadows.glsl"
#include "/lib/lighting/sun.glsl"
#include "/lib/lighting/surface.glsl"

vec3 evaluateLighting(Surface s, vec3 viewPos, vec3 sunDir, vec3 upDir, float ao) {
    float shadow = computeShadows(viewPos, s.normal);
    vec3 totalLight =
        computeAmbient(s, upDir, ao) + computeSunLight(s, sunDir) * shadow + computeBlockLight(s);
    return s.albedo * totalLight;
}

#endif // ALETHIA_LIB_LIGHTING_GLSL
