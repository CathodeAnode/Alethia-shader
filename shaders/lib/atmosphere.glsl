#ifndef ALETHIA_LIB_ATMOSPHERE_GLSL
#define ALETHIA_LIB_ATMOSPHERE_GLSL

#include "/lib/atmosphere/sky.glsl"

vec3 evaluateSky(vec3 viewPos, vec3 upPos, vec3 skyCol, vec3 fogCol) {
    return computeSkyColor(normalize(viewPos), normalize(upPos), skyCol, fogCol);
}

#endif // ALETHIA_LIB_ATMOSPHERE_GLSL
