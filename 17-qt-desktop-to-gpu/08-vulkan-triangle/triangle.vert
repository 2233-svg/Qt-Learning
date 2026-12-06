#version 440
layout(location=0) out vec3 color;
void main()
{
    vec2 positions[3] = vec2[](vec2(0,0.65),vec2(-0.65,-0.55),vec2(0.65,-0.55));
    vec3 colors[3] = vec3[](vec3(1,0.25,0.2),vec3(0.2,1,0.4),vec3(0.25,0.4,1));
    vec2 point = positions[gl_VertexIndex];
    gl_Position = vec4(point.x,-point.y,0,1);
    color = colors[gl_VertexIndex];
}
