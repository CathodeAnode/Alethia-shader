#version 450 core

in vec2 texCoord;

uniform sampler2D colortex0;

#include "/lib/post.glsl"

layout(location = 0) out vec4 fragColor;

void main() {
    vec3 color = texture(colortex0, texCoord).rgb;

    color = applyPostProcessing(color, texCoord);

    fragColor = vec4(color, 1.0);
}
