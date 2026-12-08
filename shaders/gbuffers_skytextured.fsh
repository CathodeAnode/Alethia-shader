#version 450 core

in vec2 texCoord;
in vec4 vertColor;

uniform sampler2D gtexture;
uniform float alphaTestRef;

layout(location = 0) out vec4 fragColor;

void main() {
    vec4 tex = texture(gtexture, texCoord) * vertColor;
    if (tex.a < alphaTestRef) {
        discard;
    }

    vec3 linearColor = pow(max(tex.rgb, vec3(0.0)), vec3(2.2)) * 2.0;
    fragColor = vec4(linearColor, tex.a);
}
