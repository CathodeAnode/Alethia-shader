#version 450 core

in vec2 texCoord;
in vec4 vertColor;

uniform sampler2D gtexture;
uniform float alphaTestRef;

layout(location = 0) out vec4 fragColor;

void main() {
    vec4 color = texture(gtexture, texCoord) * vertColor;
    if (color.a < alphaTestRef) {
        discard;
    }

    fragColor = color;
}
