#version 150

#moj_import <fog.glsl>

in vec3 Position;
uniform mat4 ProjMat;
uniform mat4 ModelViewMat;
uniform int FogShape;
uniform vec4 ColorModulator;

out float vertexDistance;
out vec3 skyRay;
flat out int skyPass;

void main() {
    // The two 1.20.1 sky fans have a centre and nine rim vertices at radius 512.
    // Test both dimensions so other users of the untextured shader stay intact.
    float radius = length(Position.xz);
    bool perspective = ProjMat[2].w < -0.5;
    bool disc = perspective && abs(Position.y) == 16.0 && gl_VertexID <= 9
             && (radius == 0.0 || abs(radius - 512.0) < 0.1);
    bool stars = perspective && abs(length(Position) - 100.0) < 0.01
              && ColorModulator.a <= 0.51 && all(equal(ColorModulator.rgb, vec3(ColorModulator.a)));
    skyPass = 0;
    skyRay = vec3(0.0);
    vertexDistance = 0.0;
    if (disc && Position.y > 0.0) {
        // Cover the whole view with the upper fan. Interpolating unnormalised
        // rays keeps the skyline fixed under changes of FOV, aspect and pitch.
        vec2 ndc = Position.xz / 256.0;
        gl_Position = vec4(ndc, 0.9999, 1.0);
        // A point at infinity has w=0. Use only the directional part of
        // clip x,y,w, excluding the view-bob translation in column 3.
        mat3 rayProjection = mat3(ProjMat[0].xyw, ProjMat[1].xyw, ProjMat[2].xyw);
        vec3 view = inverse(rayProjection) * vec3(ndc, 1.0);
        skyRay = inverse(mat3(ModelViewMat)) * view;
        skyPass = 1;
    } else if (disc || stars) {
        // The illustrated night sky already includes stars and a lower hemisphere.
        gl_Position = vec4(0.0, 0.0, 2.0, 1.0);
    } else {
        gl_Position = ProjMat * ModelViewMat * vec4(Position, 1.0);
        vertexDistance = fog_distance(ModelViewMat, Position, FogShape);
    }
}
