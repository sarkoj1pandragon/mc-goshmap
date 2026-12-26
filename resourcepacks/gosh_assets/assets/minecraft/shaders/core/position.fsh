#version 150

#moj_import <fog.glsl>

uniform vec4 ColorModulator;
uniform float GoshDay;
uniform float FogStart;
uniform float FogEnd;
uniform vec4 FogColor;
in float vertexDistance;
in vec3 skyRay;
flat in int skyPass;
out vec4 fragColor;

// GOSH / Red Sand. All layers sample the same world-space direction.
// The horizontal coordinate is in degrees, with west at 0 and north at 90.
float sat(float x) { return clamp(x, 0.0, 1.0); }

vec4 hash4(vec2 cell) {
    uvec2 c = uvec2(ivec2(cell));
    uvec4 h = c.x * 1597334677u + c.y * 3812015801u
            + uvec4(0u, 1597334677u, 3812015801u, 1114383182u);
    h = (h ^ (h >> 16u)) * 2246822519u;
    return vec4(h ^ (h >> 13u)) * (1.0 / 4294967296.0);
}

float valueNoise(vec2 p) {
    vec4 r = hash4(floor(p));
    vec2 f = fract(p);
    f = f*f*(3.0 - 2.0*f);
    return mix(mix(r.x, r.y, f.x), mix(r.z, r.w, f.x), f.y);
}

// Sample a volume on the unit sphere. The same world direction always
// resolves to the same cloud, including at the poles and on the horizon.
float volume(vec3 p) {
    vec2 shift = vec2(37.0, 83.0);
    vec2 uv = p.xz + floor(p.y)*shift;
    float t = fract(p.y);
    return mix(valueNoise(uv), valueNoise(uv+shift), t*t*(3.0-2.0*t));
}

float deck(vec3 p) {
    const mat3 m = mat3(1.6, -1.2, 0.0, 0.96, 1.28, 1.2, -0.72, -0.96, 1.6);
    float n = 0.51*volume(p);
    p = m*p + 7.5;
    n += 0.27*volume(p);
    p = m*p - 14.5;
    return n + 0.145*volume(p) + 0.075*volume(m*p);
}

float billow(vec2 p) {
    mat2 m = mat2(1.92, 0.79, -0.79, 1.92);
    float n = 0.48 * valueNoise(p);
    p = m*p + 28.0;
    n += 0.26 * valueNoise(p);
    p = m*p - 19.0;
    n += 0.145 * valueNoise(p);
    p = m*p;
    n += 0.075 * valueNoise(p);
    return n + 0.04 * valueNoise(m*p);
}

float mesa(float x, float centre, float cap, float height) {
    float dx = abs(x - centre) - cap;
    float wall = height - max(0.0, dx) * 5.8;
    float ledge = height*0.69 - max(0.0, dx - height*0.10) * 2.0;
    float talus = height*0.46 - max(0.0, dx - height*0.21) * 0.56;
    return max(max(wall, ledge), talus);
}

float mesas(float x) {
    float m = 0.0;
    if (x < -55.0) {
        m = max(mesa(x, -78.0, 8.0, 5.4), mesa(x, -92.0, 1.7, 8.1));
        m = max(m, mesa(x, -96.0, 0.6, 6.6));
        m = max(m, mesa(x, -140.0, 6.7, 4.1));
    } else if (x < 55.0) {
        m = max(mesa(x, -37.0, 4.5, 7.1), mesa(x, -30.7, 0.58, 5.8));
        m = max(m, mesa(x, -24.3, 0.65, 3.1));
        m = max(m, mesa(x, 30.6, 3.9, 3.35));
        m = max(m, mesa(x, 32.3, 1.7, 5.95));
        m = max(m, mesa(x, 37.5, 0.55, 5.0));
    } else {
        m = max(mesa(x, 72.0, 7.0, 4.6), mesa(x, 103.0, 4.6, 7.4));
        m = max(m, mesa(x, 111.0, 1.1, 5.1));
        m = max(m, mesa(x, 151.0, 3.2, 6.9));
        m = max(m, mesa(x, 158.0, 0.65, 4.7));
    }
    return m;
}

float ink(float distanceToEdge, float aa) {
    return 1.0 - smoothstep(-aa, aa, distanceToEdge);
}

// Small landmarks along the ridge. Positions and line widths are angular.
float waterTower(vec2 p, float aa) {
    float x = abs(p.x);
    float leg = 0.80 - p.y * 0.057;
    float structure = abs(x - leg) - 0.066;
    structure = min(structure, abs(x - abs(mod(p.y, 1.75) - 0.875)*0.77) - 0.034);
    structure = min(structure, abs(x - 0.21) - 0.034);
    structure = max(structure, p.y - 3.62);
    float tank = max(x - 0.94, abs(p.y - 4.42) - 0.78);
    float cone = max(x - 1.12, max(5.18 - p.y, p.y - 5.69 + x*0.44));
    float rim = max(x - 1.05, abs(p.y - 3.68) - 0.075);
    float aerial = max(x - 0.036, p.y - 6.14);
    return ink(min(min(tank, cone), min(rim, min(aerial, structure))), aa);
}

float powerLine(vec2 p, float aa) {
    // Rows recede along the road. Each span is a separate sagging cable.
    float span = 0.0;
    float scale = 1.0;
    float lines = 100.0;
    for (int i = 0; i < 5; ++i) {
        float x = p.x - span;
        float y = p.y - scale*4.55;
        float pole = max(abs(x + 0.034*y) - 0.092*scale, y - 0.43*scale);
        float beam = max(abs(x) - 0.87*scale, abs(y) - 0.078*scale);
        float peg = max(abs(abs(x)-0.67*scale) - 0.075*scale, abs(y-0.08*scale) - 0.14*scale);
        lines = min(lines, min(pole, min(beam, peg)));
        float t = x / (8.2*scale);
        float sag = t * (1.00 + 2.85*(1.0-t));
        float wire = abs(abs(y + (sag - 0.12)*scale) - 0.10*scale) - 0.033*scale;
        if (i < 4 && t >= 0.0 && t <= 1.0) lines = min(lines, wire);
        span += 8.2*scale;
        scale *= 0.78;
    }
    return ink(lines, aa);
}

// Extend the ridge into dry washes below the horizon, also when flying.
// The projection is continuous through the nadir, including the east seam.
vec3 basin(vec3 d, float ambient) {
    vec2 p = d.xz / (1.0-d.y);
    vec2 sand = floor(p*420.0)/420.0;
    sand = vec2(sand.x*0.26, sand.y*0.18 + 0.53*d.y);
    float wash = billow(sand*vec2(4.5,10.0)+3.9);
    float terrace = -d.y + (wash-0.5)*0.27;
    float dry = billow(sand*vec2(12.0,44.0)+wash);
    float tone = 0.044 + 0.039*step(0.08,terrace) + 0.038*step(0.21,terrace)
               + 0.042*step(0.44,terrace) - 0.038*step(0.65,terrace)
               + 0.026*step(0.55,dry) - 0.033*step(wash,0.38);
    vec3 floorInk = vec3(tone) * mix(vec3(0.38,0.41,0.48),vec3(1.58,0.89,0.63),ambient);
    return mix(vec3(0.022,0.019,0.027)+ambient*vec3(0.09,0.048,0.042),floorInk,smoothstep(0.0,0.08,-d.y));
}

float rect(vec2 p, vec2 halfSize) {
    vec2 v = abs(p) - halfSize;
    return max(v.x,v.y);
}

float segment(vec2 p, vec2 a, vec2 b, float r) {
    vec2 v = b-a;
    return length(p-a-v*sat(dot(p-a,v)/dot(v,v)))-r;
}

// Horsehead, walking beam, A-frame, crank and polished rod.
float pumpjack(vec2 p) {
    float s = segment(p,vec2(-2.7,4.6),vec2(3.0,6.0),0.24);
    s = min(s,max(abs(abs(p.x)-1.62+0.30*p.y)-0.15,p.y-5.4));
    s = min(s,rect(p-vec2(0,2.6),vec2(0.82,0.09)));
    s = min(s,segment(p,vec2(-2.6,4.6),vec2(-3.25,2.0),0.105));
    s = min(s,length(p-vec2(-3.1,1.8))-0.71);
    s = min(s,rect(p-vec2(-3.1,0.84),vec2(1.28,0.75)));
    float head = max(abs(p.y-5.3)-1.27,abs(p.x-3.14+0.19*(p.y-5.3)*(p.y-5.3))-0.52);
    s = min(s,head);
    return min(s,rect(p-vec2(3.47,2.2),vec2(0.064,3.3)));
}

float windmill(vec2 p) {
    float x = abs(p.x);
    float leg = 1.15-0.115*p.y;
    float frame = min(abs(x-leg)-0.08,abs(x-leg*abs(2.0*fract(p.y*0.47)-1.0))-0.05);
    frame = min(max(frame,p.y-9.2),rect(p-vec2(0,6.8),vec2(1.0,0.091)));
    p.y-=9.2;
    float r=length(p);
    float a=atan(p.y,p.x+0.00001);
    float spoke=abs(fract(a*2.54648+0.11)-0.5);
    float blade=max(r-2.22,spoke-0.055-0.27*smoothstep(0.76,1.1,r));
    return min(frame,min(min(abs(r-1.94)-0.055,r-0.34),blade));
}

// Five hand-lettered neon capitals on the roadside sign.
float motel(vec2 p) {
    float s = rect(vec2(abs(p.x+4.4)-0.78,p.y),vec2(0.125,1.09));
    s=min(s,segment(vec2(abs(p.x+4.4),p.y),vec2(0,0),vec2(0.78,0.98),0.13));
    s=min(s,abs(rect(p+vec2(2.1,0),vec2(0.71,0.96)))-0.13);
    s=min(s,min(rect(p,vec2(0.13,1.07)),rect(p-vec2(0,0.96),vec2(0.86,0.12))));
    s=min(s,rect(p-vec2(1.41,0),vec2(0.13,1.06)));
    s=min(s,rect(vec2(p.x-2.13,abs(p.y)-0.96),vec2(0.77,0.12)));
    s=min(s,rect(p-vec2(1.99,0),vec2(0.54,0.11)));
    return min(s,min(rect(p-vec2(3.68,0),vec2(0.13,1.07)),rect(p-vec2(4.4,-0.96),vec2(0.83,0.12))));
}

float landmarks(float x, float y, float aa, out float lamp) {
    lamp = 0.0;
    float shape = 20.0;
    if (abs(x-52.0)<4.0) {
        shape = windmill(vec2(x-52.0,y-1.0));
    } else if (abs(x+56.0)<5.0) {
        shape = pumpjack(vec2(x+56.0,y-1.1));
    } else if (abs(x-89.0)<5.0) {
        float u = abs(x-89.0);
        float width = max(0.09,1.18-y*0.13);
        float legs = abs(u-width)-0.083;
        float brace = abs(u-width*abs(fract(y*0.46)*2.0-1.0))-0.046;
        shape = max(y-8.3,min(legs,brace));
        shape = min(shape,rect(vec2(u,y-8.7),vec2(0.055,1.7)));
        shape = min(shape,rect(vec2(u,y-6.6),vec2(1.02,0.085)));
        lamp = ink(length(vec2(u,y-10.4))-0.14,aa);
    } else if (x > -160.0 && x < -117.0) {
        // Highway viaduct and the last car out of town.
        float u=x+130.0;
        float road=3.6-0.0058*(u+8.5)*(u+8.5);
        float v=y-road;
        shape=min(abs(v+0.26)-0.30,max(abs(mod(u+1.6,4.8)-2.4)-0.24,v));
        shape=min(shape,min(abs(v-0.34)-0.052,max(abs(mod(u,1.2)-0.6)-0.048,abs(v-0.17)-0.19)));
        float car=rect(vec2(u,v-0.65),vec2(3.15,0.39));
        car=min(car,max(abs(u+0.38)+0.98*(v-1.0)-1.88,abs(v-1.37)-0.43));
        car=max(car,-max(abs(u+0.38)+0.98*(v-1.0)-1.60,abs(v-1.36)-0.25));
        car=min(car,rect(vec2(u+0.17,v-1.32),vec2(0.083,0.42)));
        car=min(car,length(vec2(abs(u)-2.04,v-0.42))-0.46);
        shape=min(shape,car);
        lamp=ink(rect(vec2(u+2.91,v-0.84),vec2(0.28,0.123)),aa);
    } else if (abs(x+110.0)<9.0) {
        vec2 p = vec2(x+110.0,y-7.55);
        p.y -= 0.083*p.x;
        shape = min(rect(p,vec2(5.85,1.64)),rect(vec2(abs(p.x)-3.75,p.y+5.1),vec2(0.17,3.8)));
        shape = min(shape,rect(p+vec2(0.0,2.55),vec2(5.8,0.72)));
        lamp = ink(motel(p),aa);
        float arrow = min(rect(p+vec2(0.0,2.54),vec2(5.2,0.105)),
            segment(vec2(p.x,abs(p.y+2.54)),vec2(5.2,0),vec2(4.14,0.48),0.13));
        lamp=max(lamp,ink(arrow,aa));
    } else if (abs(x-132.0)<6.0) {
        shape = pumpjack(vec2(132.0-x,y-1.15)*0.9);
    } else if (abs(x-121.0)<4.0) {
        shape = pumpjack(vec2(121.0-x,y-1.0)*1.45);
    } else if (abs(x)>161.0) {
        float u = mod(x,360.0)-180.0;
        float base = 2.2+1.3*valueNoise(vec2(floor(u*0.7),8.0));
        shape = max(y-base,abs(u)-13.0);
        for(int i=0;i<3;i++){
            float dx = u+5.0-float(i)*3.3;
            float top = 8.2-float(i)*1.38;
            shape = min(shape,max(abs(dx)-0.51+y*0.028,y-top));
            shape = min(shape,rect(vec2(dx,y-top+0.32),vec2(0.49,0.1)));
            lamp = max(lamp,ink(length(vec2(dx,y-top))-0.13,aa));
        }
        shape = min(shape,rect(vec2(u-6.8,y-2.6),vec2(2.35,1.85)));
        lamp = max(lamp,ink(rect(vec2(u-6.8,y-3.4),vec2(1.7,0.075)),aa));
    }
    return ink(shape,aa);
}

vec3 skyline(vec3 sky, vec3 d, float y, float aa, float ambient, float red) {
    float x = degrees(atan(-d.z, -d.x));
    vec2 t = normalize(d.xz);
    float hills = valueNoise(t*8.5) * 3.0 + valueNoise(t*27.0) * 1.25;
    float silt = valueNoise(t*77.0)*0.57 + valueNoise(t*243.0)*0.27;
    float back = 0.94 + hills + silt;
    vec3 stone = mix(vec3(0.090, 0.112, 0.137), vec3(0.51, 0.225, 0.152), ambient);
    vec3 dust = sky + vec3(0.06, -0.12, -0.14)*red;
    sky = mix(sky, mix(stone, dust, 0.52), ink(y - back, aa));

    float cliff = mesas(x);
    float cracks = valueNoise(t*176.0) + 0.45*valueNoise(t*519.0);
    float eroded = 0.17*floor(cracks*1.9) + 0.44*step(1.16, cracks);
    float top = 0.70 + 0.52*silt + 0.30*hills + cliff - eroded;
    float facet = valueNoise(t*47.0 + y*0.079) + 0.32*cracks;
    float face = step(0.79, facet) * smoothstep(1.0, 3.6, cliff);
    float strata = step(0.56, fract((y + 0.18*silt + 0.075*x)*1.24));
    float cut = step(0.27, top-y) * step(1.05 + 2.75*cracks, y);
    vec3 rock = stone * (0.62 + face*cut*(0.39 + strata*0.19));
    rock += vec3(0.13,0.053,0.01)*ambient*(1.0-step(0.24,top-y));
    rock += (dust - rock) * 0.31 * (1.0 - smoothstep(0.5, 5.0, y));
    sky = mix(sky, rock, ink(y-top, aa));

    float ridge = 0.36 + 0.38*hills + 0.52*silt;
    float silhouette = ink(y - ridge, aa);
    if (x > 16.5 && x < 20.5 && y < 7.6)
        silhouette = max(silhouette, waterTower(vec2(x-18.5, y-1.0), aa));
    if (x > -31.0 && x < -4.2 && y < 7.0)
        silhouette = max(silhouette, powerLine(vec2(x+29.0, y-1.12), aa));
    if (x > -109.0 && x < -81.8 && y < 7.0)
        silhouette = max(silhouette, powerLine(vec2(x+107.0, y-1.22), aa));
    if (x > 48.0 && x < 76.0 && y < 7.0)
        silhouette = max(silhouette, powerLine(vec2(x-49.0, y-1.22), aa));
    float lamp;
    silhouette = max(silhouette,landmarks(x,y,aa,lamp));
    vec3 nearInk = vec3(0.022,0.019,0.027)+ambient*vec3(0.09,0.048,0.042);
    sky = mix(sky, nearInk, silhouette);
    sky = mix(sky, vec3(1.0,0.07,0.033), lamp);
    if (abs(x+110.0)<9.0) {
        vec2 signUV=vec2(x+110.0,y-7.55-0.083*(x+110.0));
        sky+=vec3(0.33,0.009,0.002)*exp(-4.2*max(0.0,motel(signUV)));
    }
    sky += vec3(0.83,0.02,0.005)*exp(-3.7*length(vec2(x+132.91,y-4.26)));
    float beacon = length(vec2(x - 18.5, y - 7.14));
    return sky + vec3(1.0, 0.045, 0.008) * (0.75*ink(beacon - 0.106, aa)
            + 0.62*exp(-8.0*beacon) * (1.0 - ambient));
}

vec3 redSand(vec3 d) {
    // In the clear desert the blue channel of the vanilla sky tint tracks the
    // light of the locked scene. GameTime would keep running in a frozen world.
    float light = sat(ColorModulator.b);
    float day = smoothstep(0.925, 1.0, light);
    float dusk = smoothstep(0.0, 0.52, light) * (1.0 - day);
    float ambient = smoothstep(0.02, 0.59, light);
    float h = max(0.0, d.y);
    float y = degrees(asin(clamp(d.y, -1.0, 1.0)));
    float aa = clamp(27.0*length(fwidth(d)), 0.022, 0.21);
    if (d.y < 0.0) return basin(d,ambient);
    float west = max(-d.x, 0.0);
    float warm = dusk*(0.13 + 0.87*pow(west, 3.0));
    // The standalone pack falls back to the western twilight composition.
    float angle = GoshDay < 0.0 ? acos(clamp(light*0.48-0.435,-1.0,1.0))
                                 : (GoshDay-6000.0)*0.000261799388;
    float east = -sin(angle);
    float noon = cos(angle);
    vec3 sun = normalize(vec3(east, noon+0.34, 0.46*noon));
    vec3 moon = normalize(vec3(-east, -noon-0.21, 0.58*noon));
    if (GoshDay < 0.0) moon = normalize(vec3(0.34, 0.56-light*0.41, -0.91));
    float sunDist = length(d - sun);
    float moonDist = length(d - moon);

    vec3 q = floor(d*340.0+0.5)/340.0*vec3(2.6, 9.6, 2.6);
    float weather = deck(q + vec3(8.5, 1.7, -2.6));
    float wisps = deck(q*vec3(1.8, 3.6, 1.8) + vec3(-8.6, 17.12, 3.2));
    float scud = volume(q*vec3(9.0, 16.0, 9.0));

    // Charcoal, chalk and a single red ink. Keep the brightest value low
    // enough that white signs and local lights retain the final highlight.
    vec3 high = mix(vec3(0.026,0.030,0.040),vec3(0.17),ambient) + 0.14*day;
    vec3 low = mix(vec3(0.30,0.32,0.35),vec3(0.95),ambient);
    vec3 sky = mix(high, low, exp(-2.6*h));
    sky += vec3(0.29)*warm*exp(-2.8*sunDist);
    sky += vec3(0.26, 0.285, 0.32)*(1.0-ambient)*exp(-4.6*moonDist);

    if (light < 0.5 && h > 0.0) {
        vec2 st = d.xz * (162.0/(h+1.0));
        vec4 seeds = hash4(floor(st));
        float sd = length(fract(st) - 0.18 - seeds.yz*0.64);
        float star = (1.0-smoothstep(0.02, 0.16, sd)) * step(0.971, seeds.x);
        sky += star * (0.16+0.53*seeds.w) * (1.0-ambient) * smoothstep(0.09,0.35,h);
    }
    float moonlight = 1.0 - smoothstep(0.24, 0.58, light);
    if (moonDist < 0.09) {
        vec3 right = normalize(cross(moon,vec3(0.0,1.0,0.0)));
        vec2 uv = vec2(dot(d,right), dot(d,cross(right,moon))) / 0.078;
        float rock = billow(uv*3.7 + 2.85);
        float maria = 0.066*step(0.54, rock) + 0.06*step(0.65, rock);
        float limb = smoothstep(0.89, 1.02, length(uv - vec2(-0.18, 0.09)));
        vec3 chalk = vec3(0.89, 0.91, 0.92) - maria - 0.14*limb;
        sky = mix(sky, chalk, ink((moonDist - 0.078)*57.3, aa)*moonlight);
    }
    if (sunDist < 0.65) {
        vec3 disk = mix(vec3(0.86,0.012,0.023),vec3(1.0,0.84,0.54),day);
        sky = mix(sky, disk, ink((sunDist - 0.121)*57.3, aa)*(dusk+day));
    }

    // A distant veil crosses the disk. The foreground deck has a torn
    // hard edge, a broad flat shadow and a thin rim of reflected colour.
    float veil = step(0.59, wisps + 0.09*(scud-0.5)) * (1.0-smoothstep(0.20, 0.70, h));
    sky = mix(sky, low*0.44, veil * 0.44);
    float field = weather + 0.34*(wisps-0.5) + 0.09*(scud-0.5) + 0.038*h
                  - 0.22*exp(-6.0*sunDist) - 0.24*exp(-7.0*moonDist);
    float cloud = step(0.52, field) * smoothstep(0.035, 0.24, h);
    vec3 shade = mix(vec3(0.033,0.036,0.044),vec3(0.24+day*0.095),ambient);
    shade *= 1.0-0.32*step(0.57,field)-0.25*step(0.67,field);
    sky = mix(sky, shade, cloud);
    // Sun-baked dust around the entire valley, cooling toward the zenith.
    vec3 sandLight = mix(vec3(1.0,0.50,0.265),vec3(1.0,0.81,0.60),day);
    sky *= mix(vec3(1.0),sandLight,ambient*exp(-2.55*h));
    sky += vec3(0.117,0.035,0.012)*ambient*exp(-4.0*h);
    if (y < 13.0) sky = skyline(sky, d, y, aa, ambient, warm);
    return clamp(sky, 0.0, 1.0);
}

void main() {
    if (skyPass == 1) {
        fragColor = vec4(redSand(normalize(skyRay)), 1.0);
    } else {
        fragColor = linear_fog(ColorModulator, vertexDistance, FogStart, FogEnd, FogColor);
    }
}
