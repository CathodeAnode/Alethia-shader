#ifndef ALETHIA_LIB_ATMOSPHERE_SKY_GLSL
#define ALETHIA_LIB_ATMOSPHERE_SKY_GLSL

vec3 computeSkyColor(vec3 viewDir, vec3 upDir, vec3 skyCol, vec3 fogCol) {
    float horizon = clamp(dot(viewDir, upDir), 0.0, 1.0);
    vec3 linearSky = pow(max(skyCol, vec3(0.0)), vec3(2.2));
    vec3 linearFog = pow(max(fogCol, vec3(0.0)), vec3(2.2));
    return mix(linearFog, linearSky, pow(horizon, 0.6));
}

#endif // ALETHIA_LIB_ATMOSPHERE_SKY_GLSL
