#ifndef ALETHIA_LIB_LIGHTING_SURFACE_GLSL
#define ALETHIA_LIB_LIGHTING_SURFACE_GLSL

struct Surface {
    vec3 albedo;
    vec3 normal;
    vec2 lightmap; // x: blocklight [0..1], y: skylight [0..1]
};

Surface initialSurface(vec4 baseColor, vec3 viewNormal, vec2 lmCoord) {
    return Surface(
        pow(max(baseColor.rgb, vec3(0.0)), vec3(2.2)),
        normalize(viewNormal),
        clamp(lmCoord, 0.0, 1.0)
    );
}

#endif // ALETHIA_LIB_LIGHTING_SURFACE_GLSL
