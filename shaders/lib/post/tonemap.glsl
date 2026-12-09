#ifndef ALETHIA_LIB_POST_TONEMAP_GLSL
#define ALETHIA_LIB_POST_TONEMAP_GLSL

#define TONEMAP_METHOD 1 // [0 1 2]
#define EXPOSURE 1.0     // [0.5 0.75 1.0 1.25 1.5 2.0]

vec3 tonemapReinhard(vec3 x) {
    return x / (x + vec3(1.0));
}

vec3 tonemapACES(vec3 x) {
    const float a = 2.51;
    const float b = 0.03;
    const float c = 2.43;
    const float d = 0.59;
    const float e = 0.14;
    return clamp((x * (a * x + b)) / (x * (c * x + d) + e), 0.0, 1.0);
}

vec3 applyToneMap(vec3 color, vec2 uv) {
    color *= EXPOSURE;

#if TONEMAP_METHOD == 1
    return tonemapReinhard(color);
#elif TONEMAP_METHOD == 2
    return tonemapACES(color);
#else
    return clamp(color, 0.0, 1.0);
#endif
}

#endif // ALETHIA_LIB_POST_TONEMAP_GLSL
