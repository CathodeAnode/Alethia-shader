#version 450 core

in vec2 texCoord;
in vec2 lmCoord;
in vec4 vertColor;
in vec3 viewNormal;

uniform sampler2D gtexture;
uniform float alphaTestRef;

/* RENDERTARGETS: 0,1,2 */
layout(location = 0) out vec4 outAlbedo;
layout(location = 1) out vec4 outNormal;
layout(location = 2) out vec4 outLightmap;

void main() {
    vec4 baseColor = texture(gtexture, texCoord) * vertColor;
    if (baseColor.a < alphaTestRef) {
        discard;
    }

    outAlbedo = baseColor;
    outNormal = vec4(normalize(viewNormal) * 0.5 + 0.5, 1.0);
    outLightmap = vec4(clamp(lmCoord, 0.0, 1.0), 0.0, 1.0);
}
