#ifndef ALETHIA_LIB_UTIL_NOISE_GLSL
#define ALETHIA_LIB_UTIL_NOISE_GLSL

const float PI = 3.14159265359;
const float TWO_PI = 6.28318530718;
const float GOLDEN_ANGLE = 2.39996322973;

float interleavedGradientNoise(vec2 screenPos) {
    vec3 magic = vec3(0.06711056, 0.00583715, 52.9829189);
    return fract(magic.z * fract(dot(screenPos, magic.xy)));
}

vec2 vogelDiskSample(int sampleIndex, int sampleCount, float rotationAngle) {
    float r = sqrt((float(sampleIndex) + 0.5) / float(sampleCount));
    float theta = float(sampleIndex) * GOLDEN_ANGLE + rotationAngle;
    return vec2(cos(theta), sin(theta)) * r;
}

#endif // ALETHIA_LIB_UTIL_NOISE_GLSL
