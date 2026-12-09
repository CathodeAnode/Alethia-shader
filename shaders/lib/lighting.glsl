#ifndef ALETHIA_LIB_LIGHTING_GLSL
#define ALETHIA_LIB_LIGHTING_GLSL

#include "/lib/lighting/surface.glsl"
#include "/lib/lighting/ambient.glsl"
#include "/lib/lighting/sun.glsl"
#include "/lib/lighting/blocklight.glsl"
#include "/lib/lighting/shadows.glsl"

vec3 evaluateLighting(Surface s, vec3 viewPos, vec3 sunDir) {
    float shadow = computeShadows(viewPos);
    vec3 totalLight = computeAmbient(s)
                    + computeSunLight(s, sunDir) * shadow
                    + computeBlockLight(s);
    return s.albedo * totalLight;
}

#endif // ALETHIA_LIB_LIGHTING_GLSL
