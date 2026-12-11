#ifndef ALETHIA_LIB_LIGHTING_SHADOWS_GLSL
#define ALETHIA_LIB_LIGHTING_SHADOWS_GLSL

#include "/lib/util/noise.glsl"
#include "/lib/util/space.glsl"

const int shadowMapResolution = 2048; // [1024 2048 4096]
const float shadowDistance = 128.0;   // [64.0 96.0 128.0 192.0 256.0]
const float shadowIntervalSize = 2.0;
const bool shadowHardwareFiltering0 = true;
const bool shadowHardwareFiltering1 = false;
const bool shadowtex0Nearest = false;
const bool shadowtex1Nearest = true;

#define SHADOW_SAMPLES 24      // [8 16 24 32]
#define SHADOW_SOFTNESS 1.0    // [0.25 0.5 0.75 1.0 1.5 2.0]
#define SHADOW_NORMAL_BIAS 1.0 // [0.5 0.75 1.0 1.25 1.5 2.0]
#define SHADOW_DEPTH_BIAS 1.0  // [0.5 0.75 1.0 1.25 1.5 2.0]

const int SHADOW_BLOCKER_SAMPLES = 16;
const float SHADOW_MAX_FILTER_TEXELS = 6.0;

uniform mat4 shadowModelView;
uniform mat4 shadowProjection;
uniform sampler2DShadow shadowtex0;
uniform sampler2D shadowtex1;

float estimatePenumbraTexels(
    vec2 shadowUv,
    float compareDepth,
    float texelSizeWorld,
    float depthScale
) {
    float invRes = 1.0 / float(shadowMapResolution);
    float searchRadius = clamp(0.16 * SHADOW_SOFTNESS / texelSizeWorld, 1.0, SHADOW_MAX_FILTER_TEXELS);
    float rotation = interleavedGradientNoise(gl_FragCoord.xy) * TWO_PI;

    float blockerDepthSum = 0.0;
    int blockerCount = 0;

    for (int i = 0; i < SHADOW_BLOCKER_SAMPLES; ++i) {
        vec2 offset = vogelDiskSample(i, SHADOW_BLOCKER_SAMPLES, rotation) * searchRadius;
        vec2 uv = clamp(shadowUv + offset * invRes, vec2(0.5 * invRes), vec2(1.0 - 0.5 * invRes));
        float mapDepth = texture(shadowtex1, uv).r;
        if (mapDepth < compareDepth) {
            blockerDepthSum += mapDepth;
            blockerCount++;
        }
    }

    float minPenumbra = 0.004 * SHADOW_SOFTNESS;
    float penumbraWorld = minPenumbra;
    if (blockerCount > 0) {
        float avgBlockerDepth = blockerDepthSum / float(blockerCount);
        float blockerDistWorld = max(0.0, (compareDepth - avgBlockerDepth) / max(depthScale, 1e-5));
        penumbraWorld = clamp(blockerDistWorld * 0.015 * SHADOW_SOFTNESS, minPenumbra, 0.25 * SHADOW_SOFTNESS);
    }

    return clamp(penumbraWorld / texelSizeWorld, 0.5, SHADOW_MAX_FILTER_TEXELS);
}

float sampleShadowPCF(vec2 shadowUv, float compareDepth, float radiusTexels) {
    float invRes = 1.0 / float(shadowMapResolution);
    float rotation = interleavedGradientNoise(gl_FragCoord.xy + vec2(37.0, 17.0)) * TWO_PI;
    float lit = 0.0;

    for (int i = 0; i < SHADOW_SAMPLES; ++i) {
        vec2 offset = vogelDiskSample(i, SHADOW_SAMPLES, rotation) * radiusTexels;
        vec2 uv = clamp(shadowUv + offset * invRes, vec2(0.5 * invRes), vec2(1.0 - 0.5 * invRes));
        lit += texture(shadowtex0, vec3(uv, compareDepth));
    }

    return lit / float(SHADOW_SAMPLES);
}

float computeShadows(vec3 viewPos, vec3 viewNormal) {
    vec3 shadowNormal = normalize(mat3(shadowModelView) * viewToPlayerDir(viewNormal));
    if (shadowNormal.z <= 0.0) {
        return 0.0;
    }

    vec3 shadowViewPos = (shadowModelView * vec4(viewToPlayerPos(viewPos), 1.0)).xyz;
    vec4 baseClip = shadowProjection * vec4(shadowViewPos, 1.0);
    vec3 baseNdc = baseClip.xyz / baseClip.w;

    float shadowFade = 1.0 - smoothstep(0.85, 1.0, max(abs(baseNdc.x), abs(baseNdc.y)));
    if (shadowFade <= 0.0) {
        return 1.0;
    }

    float baseTexelWorld = 2.0 / (max(abs(shadowProjection[0][0]), 1e-5) * float(shadowMapResolution));
    float distortion = getShadowDistortionFactor(baseNdc.xy);
    float texelSizeWorld = baseTexelWorld * (distortion * distortion) / (1.0 - SHADOW_DISTORTION_BIAS);

    float sinTheta = sqrt(max(0.0, 1.0 - shadowNormal.z * shadowNormal.z));
    vec3 biasedPos = shadowViewPos + shadowNormal * (texelSizeWorld * (0.75 + 1.5 * sinTheta) * SHADOW_NORMAL_BIAS);
    vec4 shadowClip = shadowProjection * vec4(biasedPos, 1.0);
    vec3 shadowPos = ndcToUv(distortShadowClipPos(shadowClip.xyz / shadowClip.w));

    if (any(lessThan(shadowPos, vec3(0.0))) || any(greaterThan(shadowPos, vec3(1.0)))) {
        return 1.0;
    }

    float depthScale = 0.25 * abs(shadowProjection[2][2]);
    float depthBias = (texelSizeWorld * 0.5 * depthScale + 0.00015) * SHADOW_DEPTH_BIAS;
    float compareDepth = clamp(shadowPos.z - depthBias, 0.0, 1.0);

    float filterRadius = estimatePenumbraTexels(shadowPos.xy, compareDepth, texelSizeWorld, depthScale);
    float visibility = sampleShadowPCF(shadowPos.xy, compareDepth, filterRadius);

    return mix(1.0, visibility, shadowFade);
}

#endif // ALETHIA_LIB_LIGHTING_SHADOWS_GLSL
