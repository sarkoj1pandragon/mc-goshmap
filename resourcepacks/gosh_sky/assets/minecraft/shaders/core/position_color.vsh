#version 150

in vec3 Position;
in vec4 Color;
uniform mat4 ModelViewMat;
uniform mat4 ProjMat;
out vec4 vertexColor;

void main() {
    gl_Position = ProjMat * ModelViewMat * vec4(Position, 1.0);
    vertexColor = Color;
    // Only the centre of the vanilla orange twilight fan is opaque. Its blue
    // component is always 0.2 and its distance is 100 before camera bob.
    if (gl_VertexID == 0 && ProjMat[2].w < -0.5 && abs(length(Position) - 100.0) < 1.0
            && abs(Color.b - 0.2) < 0.005 && Color.r > 0.38) {
        vertexColor.a = 0.0;
    }
}
