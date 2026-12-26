'use strict';
/* The map as a room to look into, with the car driving in it (WebGL 2, nothing else needed).
   Metres in the car's map frame, z up. panel.js owns the data; this only draws it and says where a touch fell.
   How tall things are is not known: the LiDAR sees one height only, so all walls get the same. */
const Scene = (() => {
  const TALL = 0.28, LOW = 0.11, WHEELS = [[0.11, 0.13], [-0.11, 0.13], [0.11, -0.13], [-0.11, -0.13]], AXLE = 0.05;
  const LIGHT = [0.42, 0.3, 0.86], LENS = Math.tan(21 * Math.PI / 180);
  const VERTEX = `#version 300 es
    layout(location=0) in vec3 p; layout(location=1) in vec3 n; layout(location=2) in vec3 c;
    uniform mat4 view, model; uniform vec3 light; uniform float shadow, dot, dark, widest;
    out vec3 at, normal, colour;
    void main() {
      vec4 w = model * vec4(p, 1.0);
      if (shadow > 0.0) w.xyz -= light * (w.z / light.z);
      at = w.xyz; normal = mat3(model) * n; colour = c * (1.0 - dark);
      gl_Position = view * w;
      gl_PointSize = min(dot / gl_Position.w, widest);
    }`;
  const FRAGMENT = `#version 300 es
    precision highp float;
    in vec3 at, normal, colour; out vec4 result;
    uniform vec3 light, eye, line; uniform vec2 turned; uniform float alpha, tall; uniform int kind;
    float grid() {
      vec2 g = vec2(at.x * turned.x + at.y * turned.y, at.y * turned.x - at.x * turned.y);
      vec2 d = abs(fract(g - 0.5) - 0.5) / fwidth(g);
      return 1.0 - min(min(d.x, d.y), 1.0);
    }
    void main() {
      vec3 c = colour; float a = alpha;
      if (kind == 1) {                                       // the car and the walls: lit
        vec3 n = normalize(normal), v = normalize(eye - at);
        if (dot(n, v) < 0.0) n = -n;
        float sun = max(dot(n, light), 0.0), shine = pow(max(dot(n, normalize(light + v)), 0.0), 40.0);
        c = c * (0.40 + 0.10 * n.z + 0.54 * sun) + 0.08 * shine;
        if (tall > 0.0 && n.z < 0.5) c *= 0.72 + 0.28 * clamp(at.z / tall, 0.0, 1.0);
      } else if (kind == 2) c = mix(c, line, grid());        // the floor
      else if (kind == 3) {                                  // what is not known yet
        float far = length(at.xy - eye.xy);
        c = mix(c, line, grid() * 0.5 * smoothstep(9.0, 1.0, far));
      } else if (kind == 4 && length(gl_PointCoord - 0.5) > 0.5) discard;
      result = vec4(c, a);
    }`;

  let canvas, gl, at = {}, car = null, room = null, loose, camera = null, ratio = 1;
  const look = { yaw: 0, pitch: 0.62, away: 0, heading: null };       // yaw: from straight behind the car

  const rgb = hex => [1, 3, 5].map(i => parseInt(hex.slice(i, i + 2), 16) / 255);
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
    for (const n of ['view', 'model', 'light', 'shadow', 'dark', 'dot', 'widest', 'eye', 'line', 'turned', 'alpha', 'tall', 'kind']) at[n] = gl.getUniformLocation(program, n);
    gl.uniform3fv(at.light, unit(LIGHT));
    gl.blendFunc(gl.SRC_ALPHA, gl.ONE_MINUS_SRC_ALPHA);
    loose = { vao: gl.createVertexArray(), buffer: gl.createBuffer() };
    gl.bindVertexArray(loose.vao);
    gl.bindBuffer(gl.ARRAY_BUFFER, loose.buffer);
    gl.enableVertexAttribArray(0);
    gl.vertexAttribPointer(0, 3, gl.FLOAT, false, 0, 0);
    fetch('/files/rover.bin').then(r => r.arrayBuffer()).then(b => { loadCar(b); ready(); }).catch(() => {});
    return true;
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

  /* `areas`: floor, wall and low, each with flat polygons (convex) and the edges between them and the rest. */
  function setRoom(areas, colour) {
    if (room) for (const r of Object.values(room)) { gl.deleteVertexArray(r.vao); gl.deleteBuffer(r.buffer); }
    room = null;
    if (!areas) return;
    room = {};
    for (const [name, tall] of [['floor', 0], ['wall', TALL], ['low', LOW]]) {
      const v = [];
      for (const p of areas[name].flat) {
        for (let i = 2; i < p.length / 2 - 0.5; i++) for (const k of [0, i - 1, i]) v.push(p[2 * k], p[2 * k + 1], tall, 0, 0, 1);
      }
      if (tall) for (const [x0, y0, x1, y1, ax, ay, bx, by] of areas[name].edges) {
        const [a, b, c, d] = [[x0, y0, 0, ax, ay, 0], [x1, y1, 0, bx, by, 0], [x1, y1, tall, bx, by, 0], [x0, y0, tall, ax, ay, 0]];
        v.push(...a, ...b, ...c, ...a, ...c, ...d);
      }
      const vao = gl.createVertexArray(), buffer = gl.createBuffer();
      gl.bindVertexArray(vao);
      gl.bindBuffer(gl.ARRAY_BUFFER, buffer);
      gl.bufferData(gl.ARRAY_BUFFER, new Float32Array(v), gl.STATIC_DRAW);
      gl.enableVertexAttribArray(0); gl.vertexAttribPointer(0, 3, gl.FLOAT, false, 24, 0);
      gl.enableVertexAttribArray(1); gl.vertexAttribPointer(1, 3, gl.FLOAT, false, 24, 12);
      room[name] = { vao, buffer, count: v.length / 6, tall, colour: rgb(colour[name]) };
    }
  }

  /* Follows the car from behind, a little late, so that turns can be seen. True while it still moves. */
  function follow(pose, share) {
    const off = look.heading === null ? 0 : Math.atan2(Math.sin(pose[2] - look.heading), Math.cos(pose[2] - look.heading));
    look.heading = look.heading === null ? pose[2] : look.heading + off * share;
    return Math.abs(off) > 0.004;
  }

  function aim(pose) {
    const w = canvas.clientWidth, h = canvas.clientHeight, away = look.away || (w < h ? 3 : 2.5);
    look.away = away;
    const a = look.heading + look.yaw, target = [pose[0] + 0.12 * Math.cos(a), pose[1] + 0.12 * Math.sin(a), 0.1];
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

  function paint(vao, count, { kind = 0, colour, alpha = 1, model = ONE, mode = gl.TRIANGLES, tall = 0, elements = false }) {
    gl.bindVertexArray(vao);
    gl.uniform1i(at.kind, kind); gl.uniform1f(at.alpha, alpha); gl.uniform1f(at.tall, tall);
    gl.uniformMatrix4fv(at.model, false, model);
    if (colour) gl.vertexAttrib3fv(2, colour);
    if (elements) gl.drawElements(mode, count, gl.UNSIGNED_SHORT, 0); else gl.drawArrays(mode, 0, count);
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
    let before = null;
    line.forEach((p, i) => {
      const a = line[Math.max(i - 1, 0)], b = line[Math.min(i + 1, line.length - 1)], l = Math.hypot(b[0] - a[0], b[1] - a[1]) || 1;
      const nx = -(b[1] - a[1]) / l * half, ny = (b[0] - a[0]) / l * half;
      const now = [[p[0] + nx, p[1] + ny, 0], [p[0] - nx, p[1] - ny, 0]];
      if (before) v.push(...before[0], ...before[1], ...now[0], ...now[0], ...before[1], ...now[1]);
      before = now;
    });
    return v;
  }
  function ring([x, y], from, to, a0 = 0, a1 = 2 * Math.PI) {
    const v = [], n = Math.max(3, Math.ceil((a1 - a0) * 8));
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
    ratio = Math.min(devicePixelRatio || 1, 2);
    if (canvas.width !== Math.round(w * ratio) || canvas.height !== Math.round(h * ratio)) { canvas.width = Math.round(w * ratio); canvas.height = Math.round(h * ratio); }
    gl.viewport(0, 0, canvas.width, canvas.height);
    aim(what.pose);
    const bg = rgb(colour.bg), [x, y, heading] = what.pose, base = placed(x, y, 0, heading);
    gl.clearColor(...bg, 1);
    gl.disable(gl.DEPTH_TEST); gl.disable(gl.STENCIL_TEST); gl.disable(gl.BLEND);
    gl.clear(gl.COLOR_BUFFER_BIT | gl.DEPTH_BUFFER_BIT | gl.STENCIL_BUFFER_BIT);
    gl.uniformMatrix4fv(at.view, false, camera.view);
    gl.uniform3fv(at.eye, camera.eye); gl.uniform3fv(at.line, rgb(colour.grid));
    gl.uniform2f(at.turned, Math.cos(what.tilt), Math.sin(what.tilt));
    gl.uniform1f(at.shadow, 0);

    // everything flat, in the order in which it lies on the floor
    const e = 12, [X, Y] = camera.eye;
    paintLoose([X - e, Y - e, 0, X + e, Y - e, 0, X + e, Y + e, 0, X - e, Y - e, 0, X + e, Y + e, 0, X - e, Y + e, 0], { kind: 3, colour: bg });
    const body = shadow => {
      const kind = shadow ? 0 : 1;
      const alpha = shadow ? 0.38 : 1;
      gl.uniform1f(at.dark, shadow ? 1 : 0);
      paint(car.body.vao, car.body.count, { kind, alpha, model: times(base, UNITS), elements: true });
      WHEELS.forEach(([wx, wy]) => {
        const left = wy > 0, turned = times(rolled(what.wheels[left ? 0 : 1]), times(placed(0, 0, 0, left ? 0 : Math.PI), UNITS));
        paint(car.wheel.vao, car.wheel.count, { kind, alpha, model: times(base, times(placed(wx, wy, AXLE, 0), turned)), elements: true });
      });
      gl.uniform1f(at.dark, 0);
    };
    if (room) {
      gl.enable(gl.STENCIL_TEST);
      gl.stencilFunc(gl.ALWAYS, 1, 255); gl.stencilOp(gl.KEEP, gl.KEEP, gl.REPLACE);
      paint(room.floor.vao, room.floor.count, { kind: 2, colour: room.floor.colour });
      gl.enable(gl.BLEND);
      gl.stencilFunc(gl.EQUAL, 1, 255); gl.stencilOp(gl.KEEP, gl.KEEP, gl.INCR);        // no spot gets dark twice
      gl.uniform1f(at.shadow, 1);
      for (const r of [room.wall, room.low]) if (r.count) paint(r.vao, r.count, { colour: [0, 0, 0], alpha: 0.38 });
      if (car) body(true);
      gl.uniform1f(at.shadow, 0);
      gl.disable(gl.STENCIL_TEST);
    }
    gl.enable(gl.BLEND);
    const accent = rgb(colour.accent);
    for (const s of what.sights) paintLoose(ring(s.at, 0, s.far, s.look - 0.17, s.look + 0.17), { colour: rgb(s.colour), alpha: 0.32 });
    paintLoose(what.trail.flatMap(p => ring(p, 0, 0.009)), { colour: rgb(colour.wall), alpha: 0.4 });
    if (what.path.length > 1) paintLoose(ribbon(what.path, 0.02), { colour: accent });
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
    gl.uniform1f(at.widest, 7 * ratio);
    gl.uniform1f(at.dot, 0.02 * canvas.height / (2 * LENS));
    paintLoose(hits, { kind: 4, colour: rgb(colour.ok), mode: gl.POINTS });
    gl.enable(gl.BLEND); gl.depthMask(false);
    for (const p of [what.goal, what.chosen]) if (p) paintLoose(tube(p, 0.13, 0.22), { colour: accent, alpha: 0.2 });
    gl.depthMask(true);
  }

  function turn(yaw, pitch) { look.yaw += yaw; look.pitch = Math.max(0.2, Math.min(1.5, look.pitch + pitch)); }
  function zoom(by) { look.away = Math.max(0.8, Math.min(12, look.away * by)); }
  function reset() { look.yaw = 0; look.pitch = 0.62; look.away = 0; }
  return { start, setRoom, follow, draw, pick, turn, zoom, reset, AXLE };
})();
