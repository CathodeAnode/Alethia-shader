#ifndef ALETHIA_LIB_LIGHTING_SUN_GLSL
#define ALETHIA_LIB_LIGHTING_SUN_GLSL

#include "/lib/lighting/surface.glsl"

vec3 computeSunLight(Surface s, vec3 sunDir) {
    float ndotl = max(dot(s.normal, sunDir), 0.0);
    float skyMask = smoothstep(0.2, 0.95, s.lightmap.y);
    vec3 sunColor = vec3(1.0, 0.95, 0.85) * 2.2;
    return sunColor * (ndotl * skyMask);
}

#endif // ALETHIA_LIB_LIGHTING_SUN_GLSL
