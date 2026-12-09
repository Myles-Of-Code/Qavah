#!/usr/bin/env node
/**
 * Deterministic generator for Qavah Monochrome Editorial launcher PNGs
 * (mipmap-mdpi through mipmap-xxxhdpi + 512x512 Play Store high-res icon).
 *
 * Uses only Node.js built-ins (fs, path, zlib) — zero external dependencies.
 */

import { mkdirSync, writeFileSync } from 'node:fs';
import { dirname, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';
import { deflateSync } from 'node:zlib';

const __dirname = dirname(fileURLToPath(import.meta.url));
const repoRoot = resolve(__dirname, '..');

// CRC32 table for valid PNG chunks
const crcTable = new Uint32Array(256);
for (let n = 0; n < 256; n += 1) {
  let c = n;
  for (let k = 0; k < 8; k += 1) {
    c = (c & 1) !== 0 ? 0xedb88320 ^ (c >>> 1) : c >>> 1;
  }
  crcTable[n] = c >>> 0;
}

function crc32(buf) {
  let c = 0xffffffff;
  for (let i = 0; i < buf.length; i += 1) {
    c = crcTable[(c ^ buf[i]) & 0xff] ^ (c >>> 8);
  }
  return (c ^ 0xffffffff) >>> 0;
}

function makeChunk(type, data) {
  const typeBuf = Buffer.from(type, 'ascii');
  const lenBuf = Buffer.alloc(4);
  lenBuf.writeUInt32BE(data.length, 0);
  const crcInput = Buffer.concat([typeBuf, data]);
  const crcBuf = Buffer.alloc(4);
  crcBuf.writeUInt32BE(crc32(crcInput), 0);
  return Buffer.concat([lenBuf, typeBuf, data, crcBuf]);
}

function encodePngRgba(width, height, rgba) {
  const sig = Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]);
  const ihdr = Buffer.alloc(13);
  ihdr.writeUInt32BE(width, 0);
  ihdr.writeUInt32BE(height, 4);
  ihdr[8] = 8; // bit depth
  ihdr[9] = 6; // RGBA
  ihdr[10] = 0;
  ihdr[11] = 0;
  ihdr[12] = 0;

  const stride = width * 4;
  const raw = Buffer.alloc((stride + 1) * height);
  for (let y = 0; y < height; y += 1) {
    const rowStart = y * (stride + 1);
    raw[rowStart] = 0; // filter none
    rgba.copy(raw, rowStart + 1, y * stride, (y + 1) * stride);
  }

  const compressed = deflateSync(raw, { level: 9 });
  return Buffer.concat([
    sig,
    makeChunk('IHDR', ihdr),
    makeChunk('IDAT', compressed),
    makeChunk('IEND', Buffer.alloc(0)),
  ]);
}

/**
 * Computes signed distance to a line segment in normalized [0..24] icon coordinates.
 */
function distToSegment(px, py, ax, ay, bx, by) {
  const vx = bx - ax;
  const vy = by - ay;
  const wx = px - ax;
  const wy = py - ay;
  const lenSq = vx * vx + vy * vy;
  const t = lenSq === 0 ? 0 : Math.max(0, Math.min(1, (wx * vx + wy * vy) / lenSq));
  const cx = ax + t * vx;
  const cy = ay + t * vy;
  return Math.hypot(px - cx, py - cy);
}

/**
 * Evaluates a 2D cubic Bezier curve at parameter t in [0..1].
 */
function evalCubic(t, p0, p1, p2, p3) {
  const u = 1 - t;
  const tt = t * t;
  const uu = u * u;
  const uuu = uu * u;
  const ttt = tt * t;
  return [
    uuu * p0[0] + 3 * uu * t * p1[0] + 3 * u * tt * p2[0] + ttt * p3[0],
    uuu * p0[1] + 3 * uu * t * p1[1] + 3 * u * tt * p2[1] + ttt * p3[1],
  ];
}

/**
 * Pre-sampled polyline segments for the exact Sign-In QavahLogoMark Q-tail:
 * M7.2,14.8
 * C8.5,11.8 11.8,11.5 14.5,14.2
 * C16.2,15.9 17.5,17.8 16.5,18.8
 * C15.5,19.8 13.5,18.2 11.8,16.8
 */
const tailCubics = [
  [[7.2, 14.8], [8.5, 11.8], [11.8, 11.5], [14.5, 14.2]],
  [[14.5, 14.2], [16.2, 15.9], [17.5, 17.8], [16.5, 18.8]],
  [[16.5, 18.8], [15.5, 19.8], [13.5, 18.2], [11.8, 16.8]],
];

const tailSegments = [];
const STEPS_PER_CUBIC = 48;
for (const [p0, p1, p2, p3] of tailCubics) {
  let prev = p0;
  for (let i = 1; i <= STEPS_PER_CUBIC; i += 1) {
    const next = evalCubic(i / STEPS_PER_CUBIC, p0, p1, p2, p3);
    tailSegments.push([prev[0], prev[1], next[0], next[1]]);
    prev = next;
  }
}

/**
 * Evaluates the exact Sign-In QavahLogoMark stroke coverage in [0..1]
 * on its canonical 24x24 viewBox (circle cx=11.5 cy=10.5 r=6.5 + stylized cord tail,
 * strokeWidth=1.9, round caps & joins).
 */
function qavahMarkAlpha(nx, ny, pixelStepInViewBox) {
  let dist = Math.abs(Math.hypot(nx - 11.5, ny - 10.5) - 6.5);

  // Fast bounding-box check around the Q tail (x in [5.5..19.5], y in [10.0..21.5])
  if (nx >= 5.5 && nx <= 19.5 && ny >= 10.0 && ny <= 21.5) {
    for (let i = 0; i < tailSegments.length; i += 1) {
      const seg = tailSegments[i];
      const d = distToSegment(nx, ny, seg[0], seg[1], seg[2], seg[3]);
      if (d < dist) dist = d;
    }
  }

  const halfStroke = 0.95; // strokeWidth = 1.9 in 24x24 viewBox
  const aa = Math.max(0.12, pixelStepInViewBox * 0.6);
  const edge = halfStroke - dist;
  return Math.max(0, Math.min(1, (edge + aa) / (2 * aa)));
}

/**
 * Signed distance to a centered rounded square in [0..1] normalized coordinates.
 */
function roundedSquareAlpha(u, v, radiusNorm, pixelStep) {
  const half = 0.5 - radiusNorm;
  const dx = Math.abs(u - 0.5) - half;
  const dy = Math.abs(v - 0.5) - half;
  const outside = Math.hypot(Math.max(dx, 0), Math.max(dy, 0));
  const inside = Math.min(Math.max(dx, dy), 0);
  const dist = outside + inside - radiusNorm;
  const aa = Math.max(0.002, pixelStep * 0.75);
  return Math.max(0, Math.min(1, (-dist + aa) / (2 * aa)));
}

function renderIconPng(size, { scale = 0.82, roundedBadge = false } = {}) {
  const rgba = Buffer.alloc(size * size * 4);
  const bgR = 0x0a;
  const bgG = 0x0a;
  const bgB = 0x0c;

  const pixelStepInViewBox = (24.0 / scale) / size;
  const pixelStepNorm = 1.0 / size;

  // 2x2 supersampling for crisp edges at every density
  const offsets = [0.25, 0.75];
  for (let y = 0; y < size; y += 1) {
    for (let x = 0; x < size; x += 1) {
      let strokeAcc = 0;
      let bgAlphaAcc = 0;
      for (const oy of offsets) {
        for (const ox of offsets) {
          const u = (x + ox) / size;
          const v = (y + oy) / size;
          // Optically center the 24x24 QavahLogoMark glyph
          const nx = 11.75 + ((u - 0.5) / scale) * 24.0;
          const ny = 11.75 + ((v - 0.5) / scale) * 24.0;
          strokeAcc += qavahMarkAlpha(nx, ny, pixelStepInViewBox);
          bgAlphaAcc += roundedBadge
            ? roundedSquareAlpha(u, v, 0.25, pixelStepNorm)
            : 1.0;
        }
      }
      const strokeAlpha = strokeAcc / 4.0;
      const bgAlpha = bgAlphaAcc / 4.0;
      const idx = (y * size + x) * 4;
      rgba[idx] = Math.round(bgR + (255 - bgR) * strokeAlpha);
      rgba[idx + 1] = Math.round(bgG + (255 - bgG) * strokeAlpha);
      rgba[idx + 2] = Math.round(bgB + (255 - bgB) * strokeAlpha);
      rgba[idx + 3] = Math.round(255 * bgAlpha);
    }
  }
  return encodePngRgba(size, size, rgba);
}

const targets = [
  { rel: 'apps/mobile/android/app/src/main/res/mipmap-mdpi/ic_launcher.png', size: 48, scale: 0.84 },
  { rel: 'apps/mobile/android/app/src/main/res/mipmap-hdpi/ic_launcher.png', size: 72, scale: 0.84 },
  { rel: 'apps/mobile/android/app/src/main/res/mipmap-xhdpi/ic_launcher.png', size: 96, scale: 0.84 },
  { rel: 'apps/mobile/android/app/src/main/res/mipmap-xxhdpi/ic_launcher.png', size: 144, scale: 0.84 },
  { rel: 'apps/mobile/android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png', size: 192, scale: 0.84 },
  { rel: 'apps/mobile/assets/branding/qavah_play_icon_512.png', size: 512, scale: 0.80 },
  { rel: 'apps/admin/web/favicon.png', size: 64, scale: 0.82, roundedBadge: true },
  { rel: 'apps/admin/web/icons/Icon-192.png', size: 192, scale: 0.82, roundedBadge: true },
  { rel: 'apps/admin/web/icons/Icon-512.png', size: 512, scale: 0.82, roundedBadge: true },
  { rel: 'apps/admin/web/icons/Icon-maskable-192.png', size: 192, scale: 0.74 },
  { rel: 'apps/admin/web/icons/Icon-maskable-512.png', size: 512, scale: 0.74 },
];

for (const t of targets) {
  const fullPath = resolve(repoRoot, t.rel);
  mkdirSync(dirname(fullPath), { recursive: true });
  const png = renderIconPng(t.size, t);
  writeFileSync(fullPath, png);
  console.log(`Generated ${t.rel} (${t.size}x${t.size}, ${png.length} bytes)`);
}
