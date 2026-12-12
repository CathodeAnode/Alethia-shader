#ifndef ALETHIA_LIB_LIGHTING_AMBIENT_GLSL
#define ALETHIA_LIB_LIGHTING_AMBIENT_GLSL

#include "/lib/lighting/surface.glsl"

vec3 computeAmbient(Surface s, vec3 upDir, float ao) {
    float upFactor = dot(s.normal, upDir) * 0.5 + 0.5;
    vec3 skyHemisphere = vec3(0.38, 0.54, 0.82);
    vec3 groundBounce = vec3(0.14, 0.13, 0.11);
    vec3 outdoorAmbient = mix(groundBounce, skyHemisphere, upFactor);

    vec3 caveAmbient = vec3(0.03, 0.035, 0.045) * (0.7 + 0.3 * upFactor);
    float skyWeight = pow(s.lightmap.y, 1.5);

    return mix(caveAmbient, outdoorAmbient, skyWeight) * ao;
}

#endif // ALETHIA_LIB_LIGHTING_AMBIENT_GLSL
