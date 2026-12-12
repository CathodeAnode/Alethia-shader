#ifndef ALETHIA_LIB_LIGHTING_AO_GLSL
#define ALETHIA_LIB_LIGHTING_AO_GLSL

#include "/lib/util/noise.glsl"
#include "/lib/util/space.glsl"

const int AO_SAMPLES = 16;
const float AO_RADIUS = 1.5;
const float AO_STRENGTH = 2.2;

uniform float viewWidth;
uniform float viewHeight;

mat3 buildTangentBasis(vec3 n) {
    vec3 up = abs(n.z) < 0.999 ? vec3(0.0, 0.0, 1.0) : vec3(1.0, 0.0, 0.0);
    vec3 tangent = normalize(cross(up, n));
    vec3 bitangent = cross(n, tangent);
    return mat3(tangent, bitangent, n);
}

float computeSSAO(vec3 viewPos, vec3 viewNormal, sampler2D depthTex) {
    float viewDist = -viewPos.z;
    float distFade = 1.0 - smoothstep(64.0, 128.0, viewDist);
    if (distFade <= 0.0) {
        return 1.0;
    }

    mat3 tbn = buildTangentBasis(viewNormal);
    float noise = interleavedGradientNoise(gl_FragCoord.xy);
    float rotation = noise * TWO_PI;
    float bias = 0.03 + 0.0025 * viewDist;
    float occlusion = 0.0;

    for (int i = 0; i < AO_SAMPLES; ++i) {
        float fi = float(i);
        float angle = fi * GOLDEN_ANGLE + rotation;
        float cosTheta = (fi + 0.5) / float(AO_SAMPLES);
        float sinTheta = sqrt(max(0.0, 1.0 - cosTheta * cosTheta));
        vec3 hemiDir = vec3(cos(angle) * sinTheta, sin(angle) * sinTheta, cosTheta);

        float r = fract(fi * 0.61803399 + noise);
        float radius = mix(0.15, 1.0, r * r) * AO_RADIUS;

        vec3 samplePos = viewPos + (tbn * hemiDir) * radius;
        vec3 sampleScreen = viewToScreenPos(samplePos);
        if (any(lessThan(sampleScreen.xy, vec2(0.0))) ||
            any(greaterThan(sampleScreen.xy, vec2(1.0)))) {
            continue;
        }

        float sceneDepth = texture(depthTex, sampleScreen.xy).r;
        if (sceneDepth >= 1.0) {
            continue;
        }

        vec3 sceneViewPos = screenToViewPos(sampleScreen.xy, sceneDepth);
        float depthDiff = sceneViewPos.z - samplePos.z;
        float rangeCheck =
            smoothstep(AO_RADIUS * 2.5, AO_RADIUS * 0.75, abs(viewPos.z - sceneViewPos.z));
        occlusion += step(bias, depthDiff) * rangeCheck;
    }

    float rawAo = clamp(1.0 - (occlusion / float(AO_SAMPLES)) * AO_STRENGTH * distFade, 0.0, 1.0);
    return clamp(pow(rawAo, 1.4), 0.1, 1.0);
}

float blurSSAO(
    vec2 uv,
    vec3 centerViewPos,
    vec3 centerNormal,
    sampler2D aoTex,
    sampler2D normalTex,
    sampler2D depthTex
) {
    vec2 texelSize = vec2(1.0 / viewWidth, 1.0 / viewHeight);
    float aoSum = 0.0;
    float weightSum = 0.0;

    for (int y = -2; y <= 2; ++y) {
        for (int x = -2; x <= 2; ++x) {
            vec2 sampleUv = clamp(uv + vec2(x, y) * texelSize, vec2(0.0), vec2(1.0));
            float sampleDepth = texture(depthTex, sampleUv).r;
            if (sampleDepth >= 1.0) {
                continue;
            }

            vec3 sampleNormal = normalize(texture(normalTex, sampleUv).xyz * 2.0 - 1.0);
            vec3 sampleViewPos = screenToViewPos(sampleUv, sampleDepth);

            float normalWeight = pow(max(dot(centerNormal, sampleNormal), 0.0), 8.0);
            float depthWeight = exp(-abs(centerViewPos.z - sampleViewPos.z) * 4.0);
            float weight = normalWeight * depthWeight;

            aoSum += texture(aoTex, sampleUv).z * weight;
            weightSum += weight;
        }
    }

    return (weightSum > 1e-4) ? (aoSum / weightSum) : texture(aoTex, uv).z;
}

#endif // ALETHIA_LIB_LIGHTING_AO_GLSL
