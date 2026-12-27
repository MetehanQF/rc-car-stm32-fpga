'use strict';
/* The map as a room to look into, with the car driving in it (WebGL 2, nothing else needed).
   Metres in the car's map frame, z up. panel.js owns the data; this only draws it and says where a touch fell.
   How tall things are is not known: the LiDAR sees one height only, so all walls get the same. */
const Scene = (() => {
  const TALL = 0.28, LOW = 0.11, WHEELS = [[0.11, 0.13], [-0.11, 0.13], [0.11, -0.13], [-0.11, -0.13]], AXLE = 0.05, LIDAR = -0.045;
  const LIGHT = [0.42, 0.3, 0.86], LENS = Math.tan(21 * Math.PI / 180);
  const VERTEX = `#version 300 es
    layout(location=0) in vec3 p; layout(location=1) in vec3 n; layout(location=2) in vec3 c;
    uniform mat4 view, model; uniform vec3 light; uniform float shadow, dot, dark, widest; uniform int kind;
    out vec3 at, normal, colour; out float along;
    void main() {
      vec3 q = p;
      along = 0.0;
      if (kind == 5) { along = p.z; q.z = 0.0; }               // the way: z tells how far along it is
      vec4 w = model * vec4(q, 1.0);
      if (shadow > 0.0) w.xyz -= light * (w.z / light.z);
      at = w.xyz; normal = mat3(model) * n; colour = pow(c, vec3(2.2)) * (1.0 - dark);
      gl_Position = view * w;
      gl_PointSize = min(dot / gl_Position.w, widest);
    }`;
  /* Night in the room: a cool light from above, the car's own headlights, and what its LiDAR sweeps over. */
  const FRAGMENT = `#version 300 es
    precision highp float; precision highp int;
    in vec3 at, normal, colour; in float along; out vec4 result;
    uniform vec3 light, eye, line, haze, middle; uniform vec2 turned; uniform vec4 car, corners, sweep;
    uniform float alpha, tall, time, thin, beam, driven; uniform int kind; uniform sampler2D near;
    float grid(float size) {
      vec2 g = vec2(at.x * turned.x + at.y * turned.y, at.y * turned.x - at.x * turned.y) / size;
      vec2 d = abs(fract(g - 0.5) - 0.5) / fwidth(g);
      return 1.0 - min(min(d.x, d.y), 1.0);
    }
    vec3 lamps(vec3 n) {
      vec3 sum = vec3(0.0);
      for (int i = 0; i < 2; i++) {
        float side = i == 0 ? 0.07 : -0.07;
        vec3 from = vec3(car.xy + 0.19 * car.zw + side * vec2(-car.w, car.z), 0.085), way = at - from;
        float far = length(way);
        way /= far;
        float cone = smoothstep(0.76, 1.0, inner(way, normalize(vec3(car.zw, -0.10))));
        sum += vec3(1.0, 0.84, 0.60) * cone * (0.30 + 0.70 * max(-inner(way, n), 0.0)) / (0.85 + 0.9 * far * far);
      }
      return sum;
    }
    void main() {
      vec3 c = colour, v = normalize(eye - at), n = vec3(0.0, 0.0, 1.0);
      float a = alpha, away = length(at - eye);
      if (kind == 4) {                                         // where the laser hit: a glowing dot
        float r = length(gl_PointCoord - 0.5) * 2.0;
        if (r > 1.0) discard;
        result = vec4(pow(c, vec3(0.4545)) + 0.5 * smoothstep(0.45, 0.0, r), a * (smoothstep(0.55, 0.25, r) + 0.35 * (1.0 - r)));
        return;
      }
      if (kind == 8 && length(gl_PointCoord - 0.5) > 0.5) discard;
      if (kind == 5 && along < driven) discard;
      if (kind == 0 || kind == 5 || kind == 6 || kind == 8) {               // flat signs on the floor
        if (kind == 5) c *= 1.0 + 1.6 * pow(0.5 + 0.5 * cos(6.2832 * (along * 2.2 - time * 0.9)), 6.0);
        if (kind == 6) a *= 0.35 + 0.65 * smoothstep(0.62, 0.0, length(at.xy - middle.xy));
        result = vec4(pow(c, vec3(0.4545)), a);
        return;
      }
      if (kind == 1 || kind == 7) {                            // walls; 7: the car
        n = normalize(normal);
        if (inner(n, v) < 0.0) n = -n;
        if (kind == 1) {                                       // what stands between the eye and the car lets it through
          vec3 to = middle - eye;
          float t = inner(at - eye, to) / inner(to, to), off = length(at - eye - t * to);
          float hide = (1.0 - smoothstep(0.28, 0.5, off)) * (1.0 - smoothstep(0.80, 0.93, t)) * thin;
          vec2 g = mod(floor(gl_FragCoord.xy), 4.0);
          float order = mod(g.x * 5.0 + g.y * 11.0 + floor(g.y * 0.5) * 3.0, 16.0) / 16.0;
          if (hide * 0.86 > order) discard;
        }
      }
      float sky = 0.5 + 0.5 * n.z;
      vec3 lit = mix(vec3(0.07, 0.05, 0.13), vec3(0.17, 0.18, 0.28), sky) + vec3(0.42, 0.42, 0.50) * max(inner(n, light), 0.0);
      if (kind == 7) {
        lit = lit * vec3(2.5, 2.35, 2.05) + 0.10;
        float shine = pow(max(inner(n, normalize(light + v)), 0.0), 36.0), rim = pow(1.0 - max(inner(n, v), 0.0), 3.0);
        vec3 own = c;
        c = c * lit + vec3(0.5, 0.55, 0.7) * (0.22 * shine) + vec3(0.34, 0.20, 0.85) * (0.20 * rim);
        if (distance(own, vec3(1.0, 0.90, 0.62)) < 0.12) c = vec3(3.2, 2.7, 1.9);       // its lamps
        if (distance(own, vec3(1.0, 0.10, 0.065)) < 0.06) c = vec3(2.6, 0.16, 0.10);
      } else {
        lit += lamps(n) * beam;
        if (kind == 1) lit *= vec3(1.12, 1.02, 0.92);
        if (kind == 2 || kind == 3) {
          float fine = 1.0 - smoothstep(2.0, 7.0, away);
          c = mix(c, line, grid(1.0) * (kind == 2 ? 0.85 : 0.5));
          if (kind == 2) c = mix(c, line, grid(0.25) * 0.22 * fine);
          vec2 uv = (at.xy - corners.xy) / corners.zw;
          if (all(greaterThan(uv, vec2(0.0))) && all(lessThan(uv, vec2(1.0)))) lit *= 1.0 - 0.62 * smoothstep(0.04, 0.55, texture(near, uv).r);
          if (kind == 2 && sweep.w > 0.0) {                    // the LiDAR's turn, slowed down so that it can be seen
            vec2 to = at.xy - sweep.xy;
            float behind = fract((sweep.z - atan(to.y, to.x)) / 6.2832), far = length(to);
            lit += vec3(0.05, 0.75, 0.62) * sweep.w * pow(1.0 - behind, 7.0) * smoothstep(5.5, 0.3, far) * smoothstep(0.12, 0.35, far);
          }
        } else if (tall > 0.0 && n.z < 0.5) lit *= 0.55 + 0.45 * smoothstep(0.0, 0.75, at.z / tall);
        c *= lit;
      }
      float bright = max(max(c.r, c.g), max(c.b, 1e-4));       // held down as a whole, so that the colours stay
      c = mix(c * (1.0 - exp(-bright * 1.7)) / bright, 1.0 - exp(-c * 1.7), 0.25);
      if (kind != 7) c = mix(c, haze, 1.0 - exp(-pow(away * (kind == 3 ? 0.16 : 0.085), 2.0)));
      float grain = fract(sin(inner(gl_FragCoord.xy, vec2(12.9898, 78.233))) * 43758.5453) - 0.5;      // no steps in the soft light
      result = vec4(pow(c, vec3(0.4545)) + grain / 160.0, a);
    }`.replace(/\binner\(/g, 'dot(');

  let canvas, gl, at = {}, car = null, room = null, loose, way, camera = null, ratio = 1, near = null, corners = [0, 0, 1, 1], tinted = [];
  let quality = 1, slow = 16, drawn = 0;
  const look = { yaw: 0, pitch: 0.62, away: 0, heading: null };       // yaw: from straight behind the car

  const rgb = hex => [1, 3, 5].map(i => parseInt(hex.slice(i, i + 2), 16) / 255);
  const linear = a => a.map(x => x ** 2.2);
  const minus = (a, b) => a.map((x, i) => x - b[i]), scaled = (a, k) => a.map(x => x * k);
  const cross = (a, b) => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]];
  const inner = (a, b) => a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
  const unit = a => scaled(a, 1 / Math.hypot(...a));
  const UNITS = [5e-5, 0, 0, 0, 0, 5e-5, 0, 0, 0, 0, 5e-5, 0, 0, 0, 0, 1];         // of rover.bin
  const ONE = [1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1];
  function times(a, b) {
    const m = new Array(16).fill(0);
    for (let c = 0; c < 4; c++) for (let r = 0; r < 4; r++) for (let k = 0; k < 4; k++) m[c * 4 + r] += a[k * 4 + r] * b[c * 4 + k];
    return m;
  }
  const placed = (x, y, z, a) => [Math.cos(a), Math.sin(a), 0, 0, -Math.sin(a), Math.cos(a), 0, 0, 0, 0, 1, 0, x, y, z, 1];
  const rolled = a => [Math.cos(a), 0, -Math.sin(a), 0, 0, 1, 0, 0, Math.sin(a), 0, Math.cos(a), 0, 0, 0, 0, 1];

  /* False where the browser cannot draw this, or could only without a graphics card and nobody insists. */
  function start(c, ready, insist) {
    canvas = c;
    gl = canvas.getContext('webgl2', { antialias: true, stencil: true, alpha: false, failIfMajorPerformanceCaveat: !insist });
    if (!gl) return false;
    const card = gl.getExtension('WEBGL_debug_renderer_info');              // not every browser owns up to having none
    if (!insist && card && /swiftshader|llvmpipe|software/i.test(gl.getParameter(card.UNMASKED_RENDERER_WEBGL))) return false;
    const program = gl.createProgram();
    for (const [type, text] of [[gl.VERTEX_SHADER, VERTEX], [gl.FRAGMENT_SHADER, FRAGMENT]]) {
      const s = gl.createShader(type);
      gl.shaderSource(s, text); gl.compileShader(s); gl.attachShader(program, s);
    }
    gl.linkProgram(program);
    if (!gl.getProgramParameter(program, gl.LINK_STATUS)) { console.warn(gl.getProgramInfoLog(program)); return false; }
    gl.useProgram(program);
    for (const n of ['view', 'model', 'light', 'shadow', 'dark', 'dot', 'widest', 'eye', 'line', 'haze', 'middle', 'turned', 'car', 'corners', 'sweep', 'alpha', 'tall', 'time', 'thin', 'beam', 'driven', 'kind']) at[n] = gl.getUniformLocation(program, n);
    gl.uniform3fv(at.light, unit(LIGHT));
    gl.blendFunc(gl.SRC_ALPHA, gl.ONE_MINUS_SRC_ALPHA);
    [loose, way] = [0, 1].map(() => {
      const one = { vao: gl.createVertexArray(), buffer: gl.createBuffer(), of: null, count: 0 };
      gl.bindVertexArray(one.vao);
      gl.bindBuffer(gl.ARRAY_BUFFER, one.buffer);
      gl.enableVertexAttribArray(0);
      gl.vertexAttribPointer(0, 3, gl.FLOAT, false, 0, 0);
      return one;
    });
    near = gl.createTexture();
    shade({ data: new Uint8Array(1), w: 1, h: 1, x: 0, y: 0, res: 1 });
    fetch('/files/rover.bin').then(r => r.arrayBuffer()).then(b => { loadCar(b); ready(); }).catch(() => {});
    return true;
  }

  /* How close the walls are, as a picture of the floor: it is darker in the corners. */
  function shade({ data, w, h, x, y, res }) {
    corners = [x, y, w * res, h * res];
    gl.bindTexture(gl.TEXTURE_2D, near);
    gl.pixelStorei(gl.UNPACK_ALIGNMENT, 1);
    gl.texImage2D(gl.TEXTURE_2D, 0, gl.R8, w, h, 0, gl.RED, gl.UNSIGNED_BYTE, data);
    for (const [k, v] of [[gl.TEXTURE_MIN_FILTER, gl.LINEAR], [gl.TEXTURE_MAG_FILTER, gl.LINEAR], [gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE], [gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE]]) gl.texParameteri(gl.TEXTURE_2D, k, v);
  }

  function loadCar(bytes) {                                   // written by model.py
    const [bodyV, wheelV, bodyI] = new Uint32Array(bytes, 0, 3), all = 12 + 12 * (bodyV + wheelV);
    const part = (from, vertices, first, count) => {
      const vao = gl.createVertexArray();
      gl.bindVertexArray(vao);
      gl.bindBuffer(gl.ARRAY_BUFFER, gl.createBuffer());
      gl.bufferData(gl.ARRAY_BUFFER, new Uint8Array(bytes, from, 12 * vertices), gl.STATIC_DRAW);
      for (const [i, type, norm, offset] of [[0, gl.SHORT, false, 0], [1, gl.BYTE, true, 6], [2, gl.UNSIGNED_BYTE, true, 9]]) {
        gl.enableVertexAttribArray(i); gl.vertexAttribPointer(i, 3, type, norm, 12, offset);
      }
      gl.bindBuffer(gl.ELEMENT_ARRAY_BUFFER, gl.createBuffer());
      gl.bufferData(gl.ELEMENT_ARRAY_BUFFER, new Uint16Array(bytes, all + 2 * first, count), gl.STATIC_DRAW);
      return { vao, count };
    };
    car = { body: part(12, bodyV, 0, bodyI), wheel: part(12 + 12 * bodyV, wheelV, bodyI, (bytes.byteLength - all) / 2 - bodyI) };
  }

  /* `areas` from room.js: floor, wall and low, each as triangles. */
  function setRoom(areas, colour, closeness, tints = []) {
    for (const r of [...Object.values(room || {}), ...tinted]) { gl.deleteVertexArray(r.vao); gl.deleteBuffer(r.buffer); }
    room = null; tinted = [];
    if (!areas) return;
    shade(closeness);
    room = {};
    for (const [name, { solid, tall, tint }] of [...Object.entries(areas), ...tints.map(t => ['tint', t])]) {
      const vao = gl.createVertexArray(), buffer = gl.createBuffer();
      gl.bindVertexArray(vao);
      gl.bindBuffer(gl.ARRAY_BUFFER, buffer);
      gl.bufferData(gl.ARRAY_BUFFER, solid, gl.STATIC_DRAW);
      gl.enableVertexAttribArray(0); gl.vertexAttribPointer(0, 3, gl.FLOAT, false, 24, 0);
      gl.enableVertexAttribArray(1); gl.vertexAttribPointer(1, 3, gl.FLOAT, false, 24, 12);
      const one = { vao, buffer, count: solid.length / 6, tall, colour: rgb(tint || colour[name]) };
      if (tint) tinted.push(one); else room[name] = one;
    }
  }

  /* Follows the car from behind, a little late, so that turns can be seen. True while it still moves. */
  function follow(pose, share) {
    const off = look.heading === null ? 0 : Math.atan2(Math.sin(pose[2] - look.heading), Math.cos(pose[2] - look.heading));
    look.heading = look.heading === null ? pose[2] : look.heading + off * share;
    return Math.abs(off) > 0.004;
  }

  function aim(pose, ahead) {
    const w = canvas.clientWidth, h = canvas.clientHeight, away = look.away || (w < h ? 3 : 2.5);
    look.away = away;
    const a = look.heading + look.yaw, target = [pose[0] + ahead * Math.cos(a), pose[1] + ahead * Math.sin(a), ahead ? 0.1 : 0.125];
    const back = [-Math.cos(a) * Math.cos(look.pitch), -Math.sin(a) * Math.cos(look.pitch), Math.sin(look.pitch)];
    const eye = target.map((t, i) => t + away * back[i]);
    const f = scaled(back, -1), r = unit(cross(f, [0, 0, 1])), u = cross(r, f), n = 0.05 * away, far = away + 40, wide = LENS * w / h;
    const seen = [r[0], u[0], -f[0], 0, r[1], u[1], -f[1], 0, r[2], u[2], -f[2], 0, -inner(r, eye), -inner(u, eye), inner(f, eye), 1];
    const lens = [1 / wide, 0, 0, 0, 0, 1 / LENS, 0, 0, 0, 0, (far + n) / (n - far), -1, 0, 0, 2 * far * n / (n - far), 0];
    camera = { eye, f, r, u, wide, view: times(lens, seen), w, h };
  }

  /* Where on the floor the point (x, y) of the picture is. */
  function pick(x, y) {
    if (!camera) return null;
    const a = (2 * x / camera.w - 1) * camera.wide, b = (1 - 2 * y / camera.h) * LENS;
    const d = camera.f.map((v, i) => v + a * camera.r[i] + b * camera.u[i]);
    if (d[2] > -0.05) return null;                            // the sky, or too near to it to mean a place
    const t = -camera.eye[2] / d[2];
    return [camera.eye[0] + t * d[0], camera.eye[1] + t * d[1]];
  }

  /* And the other way round: where in the picture a place is, null when behind the eye. */
  function project(p) {
    if (!camera) return null;
    const to = minus(p, camera.eye), deep = inner(to, camera.f);
    if (deep < 0.2) return null;
    return [camera.w / 2 * (1 + inner(to, camera.r) / deep / camera.wide), camera.h / 2 * (1 - inner(to, camera.u) / deep / LENS), deep];
  }

  function paint(vao, count, { kind = 0, colour, alpha = 1, model = ONE, mode = gl.TRIANGLES, tall = 0, elements = false, first = 0 }) {
    gl.bindVertexArray(vao);
    gl.uniform1i(at.kind, kind); gl.uniform1f(at.alpha, alpha); gl.uniform1f(at.tall, tall);
    gl.uniformMatrix4fv(at.model, false, model);
    if (colour) gl.vertexAttrib3fv(2, colour);
    if (elements) gl.drawElements(mode, count, gl.UNSIGNED_SHORT, 0); else gl.drawArrays(mode, first, count);
  }
  function paintLoose(points, how) {
    if (!points.length) return;
    gl.bindVertexArray(loose.vao);
    gl.bindBuffer(gl.ARRAY_BUFFER, loose.buffer);
    gl.bufferData(gl.ARRAY_BUFFER, new Float32Array(points), gl.DYNAMIC_DRAW);
    gl.vertexAttrib3f(1, 0, 0, 1);
    paint(loose.vao, points.length / 3, how);
  }

  function ribbon(line, half) {
    const v = [];
    let before = null, far = 0;
    line.forEach((p, i) => {
      const a = line[Math.max(i - 1, 0)], b = line[Math.min(i + 1, line.length - 1)], l = Math.hypot(b[0] - a[0], b[1] - a[1]) || 1;
      const nx = -(b[1] - a[1]) / l * half, ny = (b[0] - a[0]) / l * half;
      if (i) far += Math.hypot(p[0] - line[i - 1][0], p[1] - line[i - 1][1]);
      const now = [[p[0] + nx, p[1] + ny, far], [p[0] - nx, p[1] - ny, far]];
      if (before) v.push(...before[0], ...before[1], ...now[0], ...now[0], ...before[1], ...now[1]);
      before = now;
    });
    return v;
  }
  function ring([x, y], from, to, a0 = 0, a1 = 2 * Math.PI) {
    const v = [], n = Math.max(3, Math.ceil((a1 - a0) * 8 * Math.max(1, 5 * to)));
    for (let i = 0; i < n; i++) {
      const [a, b] = [a0 + (a1 - a0) * i / n, a0 + (a1 - a0) * (i + 1) / n], p = (r, t) => [x + r * Math.cos(t), y + r * Math.sin(t), 0];
      v.push(...p(from, a), ...p(to, a), ...p(to, b), ...p(from, a), ...p(to, b), ...p(from, b));
    }
    return v;
  }
  function tube([x, y], r, tall) {
    const v = [];
    for (let i = 0; i < 40; i++) {
      const [ax, ay, bx, by] = [i, i + 1].flatMap(k => [x + r * Math.cos(k * Math.PI / 20), y + r * Math.sin(k * Math.PI / 20)]);
      v.push(ax, ay, 0, bx, by, 0, bx, by, tall, ax, ay, 0, bx, by, tall, ax, ay, tall);
    }
    return v;
  }

  /* what: pose, tilt, wheels [left, right] in radians, path and trail as points, scan flat in cm, goal, chosen,
     sights [{at, look, far, colour}], colour by name */
  function draw(what) {
    const w = canvas.clientWidth, h = canvas.clientHeight, colour = what.colour;
    ratio = Math.min(devicePixelRatio || 1, 2) * quality;
    if (canvas.width !== Math.round(w * ratio) || canvas.height !== Math.round(h * ratio)) { canvas.width = Math.round(w * ratio); canvas.height = Math.round(h * ratio); }
    gl.viewport(0, 0, canvas.width, canvas.height);
    aim(what.pose, what.stage ? 0 : 0.12);
    const haze = rgb(colour.haze), [x, y, heading] = what.pose, base = placed(x, y, 0, heading), time = (what.time || 0) / 1000;
    gl.clearColor(...haze, 1);
    gl.disable(gl.DEPTH_TEST); gl.disable(gl.STENCIL_TEST); gl.disable(gl.BLEND);
    gl.clear(gl.COLOR_BUFFER_BIT | gl.DEPTH_BUFFER_BIT | gl.STENCIL_BUFFER_BIT);
    gl.uniformMatrix4fv(at.view, false, camera.view);
    gl.uniform3fv(at.eye, camera.eye); gl.uniform3fv(at.line, linear(rgb(colour.grid)));
    gl.uniform3fv(at.haze, linear(haze)); gl.uniform3f(at.middle, x, y, 0.1); gl.uniform1f(at.time, time); gl.uniform1f(at.thin, 1); gl.uniform1f(at.beam, what.stage ? 0.9 : 3.0);
    gl.uniform4f(at.car, x, y, Math.cos(heading), Math.sin(heading)); gl.uniform4f(at.corners, ...corners);
    gl.uniform4f(at.sweep, x + LIDAR * Math.cos(heading), y + LIDAR * Math.sin(heading), -time * 2.6, what.sweep || 0);
    gl.uniform2f(at.turned, Math.cos(what.tilt), Math.sin(what.tilt));
    gl.uniform1f(at.shadow, 0);

    // everything flat, in the order in which it lies on the floor
    const e = 30, [X, Y] = camera.eye;
    if (what.stage) { gl.enable(gl.STENCIL_TEST); gl.stencilFunc(gl.ALWAYS, 1, 255); gl.stencilOp(gl.KEEP, gl.KEEP, gl.REPLACE); }
    paintLoose([X - e, Y - e, 0, X + e, Y - e, 0, X + e, Y + e, 0, X - e, Y - e, 0, X + e, Y + e, 0, X - e, Y + e, 0], { kind: 3, colour: rgb(colour.bg) });
    const body = shadow => {
      const kind = shadow ? 0 : 7, alpha = shadow ? 0.5 : 1;
      gl.uniform1f(at.dark, shadow ? 1 : 0);
      paint(car.body.vao, car.body.count, { kind, alpha, model: times(base, UNITS), elements: true });
      WHEELS.forEach(([wx, wy]) => {
        const left = wy > 0, turned = times(rolled(what.wheels[left ? 0 : 1]), times(placed(0, 0, 0, left ? 0 : Math.PI), UNITS));
        paint(car.wheel.vao, car.wheel.count, { kind, alpha, model: times(base, times(placed(wx, wy, AXLE, 0), turned)), elements: true });
      });
      gl.uniform1f(at.dark, 0);
    };
    if (room || what.stage) {
      gl.enable(gl.STENCIL_TEST);
      gl.stencilFunc(gl.ALWAYS, 1, 255); gl.stencilOp(gl.KEEP, gl.KEEP, gl.REPLACE);
      if (room) for (const f of [room.floor, ...tinted, room.drop]) paint(f.vao, f.count, { kind: 2, colour: f.colour });
      gl.enable(gl.BLEND);
      gl.stencilFunc(gl.EQUAL, 1, 255); gl.stencilOp(gl.KEEP, gl.KEEP, gl.INCR);        // no spot gets dark twice
      gl.uniform1f(at.shadow, 1);
      if (room) for (const r of [room.wall, room.low]) if (r.count) paint(r.vao, r.count, { colour: [0, 0, 0], alpha: 0.42 });
      if (car) body(true);
      gl.uniform1f(at.shadow, 0);
      gl.disable(gl.STENCIL_TEST);
    }
    gl.enable(gl.BLEND);
    const accent = rgb(colour.accent);
    for (const z of what.zones || []) {
      paintLoose([0, 1, 2, 0, 2, 3].flatMap(i => [...z[i], 0]), { colour: rgb(colour.bad), alpha: 0.2 });
      paintLoose(z.flatMap((p, i) => [...p, 0, ...z[(i + 1) % 4], 0]), { colour: rgb(colour.bad), alpha: 0.9, mode: gl.LINES });
    }
    for (const s of what.sights) paintLoose(ring(s.at, 0, s.far, s.look - 0.17, s.look + 0.17), { kind: 6, colour: rgb(s.colour), alpha: 0.5 });
    for (const [r, alpha] of what.rings || []) paintLoose(ring([x, y], r, r + 0.006), { colour: accent, alpha });
    gl.uniform1f(at.widest, 9 * ratio);
    gl.uniform1f(at.dot, 0.02 * canvas.height / (2 * LENS));
    paintLoose(what.trail.flatMap(p => [p[0], p[1], 0]), { kind: 8, colour: rgb(colour.wall), alpha: 0.4, mode: gl.POINTS });
    if (what.path !== way.of) {
      way.of = what.path;
      way.count = 0;
      if (what.path.length > 1) {
        const wide = ribbon(what.path, 0.065), all = new Float32Array([...wide, ...ribbon(what.path, 0.02)]);
        way.count = wide.length / 3;
        gl.bindBuffer(gl.ARRAY_BUFFER, way.buffer);
        gl.bufferData(gl.ARRAY_BUFFER, all, gl.DYNAMIC_DRAW);
      }
    }
    if (way.count) {
      gl.uniform1f(at.driven, what.driven || 0);
      paint(way.vao, way.count, { kind: 5, colour: accent, alpha: 0.16 });
      paint(way.vao, way.count, { kind: 5, colour: accent, first: way.count });
    }
    for (const [p, going] of [[what.goal, true], [what.chosen, false]]) if (p) {
      paintLoose(ring(p, 0, 0.2), { colour: accent, alpha: 0.22 });
      paintLoose(ring(p, 0, 0.045), { colour: accent });
      if (going) paintLoose(ring(p, 0.105, 0.13), { colour: accent });
      else for (let i = 0; i < 6; i++) paintLoose(ring(p, 0.105, 0.13, i * Math.PI / 3, i * Math.PI / 3 + 0.65), { colour: accent });
    }

    // everything that stands
    gl.enable(gl.DEPTH_TEST); gl.disable(gl.BLEND);
    if (room) for (const r of [room.wall, room.low]) if (r.count) paint(r.vao, r.count, { kind: 1, colour: r.colour, tall: r.tall });
    if (car) body(false);
    const hits = [];
    for (let i = 0; i < what.scan.length; i += 2) {           // nearer to the eye on its own ray, clear of the wall they are on
      const p = [what.scan[i] / 100, what.scan[i + 1] / 100, TALL * 0.8], back = minus(camera.eye, p), l = Math.hypot(...back);
      hits.push(...p.map((v, k) => v + back[k] / l * Math.min(0.16, l / 2)));
    }
    gl.enable(gl.BLEND); gl.depthMask(false);
    gl.uniform1f(at.widest, 15 * ratio);
    gl.uniform1f(at.dot, 0.05 * canvas.height / (2 * LENS));
    paintLoose(hits, { kind: 4, colour: rgb(colour.ok), mode: gl.POINTS });
    for (const p of [what.goal, what.chosen]) if (p) paintLoose(tube(p, 0.13, 0.22), { colour: accent, alpha: 0.2 });
    gl.depthMask(true);
  }

  /* Told how long each picture took: where that is too long for smooth motion, they are drawn a little coarser. */
  function pace(ms) {
    if (ms > 120) return;
    slow += (ms - slow) * 0.05;
    if (++drawn > 50 && slow > 22 && quality > 0.5) { quality -= 0.15; drawn = 0; slow = 16; }
  }
  function turn(yaw, pitch) { look.yaw += yaw; look.pitch = Math.max(0.2, Math.min(1.5, look.pitch + pitch)); }
  function zoom(by) { look.away = Math.max(0.8, Math.min(12, look.away * by)); }
  function stand(yaw, pitch, away) { Object.assign(look, { yaw, pitch, away, heading: 0 }); }
  function reset() { look.yaw = 0; look.pitch = 0.62; look.away = 0; }
  return { TALL, LOW, start, setRoom, pace, follow, draw, pick, project, turn, zoom, reset, stand, AXLE };
})();
