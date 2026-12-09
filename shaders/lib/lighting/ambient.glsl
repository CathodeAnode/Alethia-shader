#ifndef ALETHIA_LIB_LIGHTING_AMBIENT_GLSL
#define ALETHIA_LIB_LIGHTING_AMBIENT_GLSL

#include "/lib/lighting/surface.glsl"

vec3 computeAmbient(Surface s) {
    vec3 caveAmbient = vec3(0.03, 0.035, 0.045);
    vec3 skyAmbient = vec3(0.22, 0.30, 0.45);
    return mix(caveAmbient, skyAmbient, s.lightmap.y);
}

#endif // ALETHIA_LIB_LIGHTING_AMBIENT_GLSL
