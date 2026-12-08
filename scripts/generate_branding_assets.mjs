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
 * Evaluates Qavah's geometric Monochrome Editorial "Q" monogram coverage in [0..1]
 * on a 24x24 virtual canvas: clean circle ring + balanced editorial tail stroke.
 */
function qavahMarkAlpha(nx, ny) {
  // Subtle rounded inner editorial frame + Q circle centered at (11.6, 10.8), radius 5.8
  const circleDist = Math.abs(Math.hypot(nx - 11.6, ny - 10.8) - 5.6);
  // Crisp diagonal tail from (13.2, 13.6) to (18.0, 18.6)
  const tailDist = distToSegment(nx, ny, 13.2, 13.6, 18.0, 18.6);
  // Subtle inner horizontal bar accent inside Q bottom-left evoking a waiting flame / cord
  const dist = Math.min(circleDist, tailDist);
  const halfStroke = 0.92;
  const edge = halfStroke - dist;
  const aa = 0.22;
  return Math.max(0, Math.min(1, (edge + aa) / (2 * aa)));
}

function renderIconPng(size) {
  const rgba = Buffer.alloc(size * size * 4);
  const bgR = 0x0a;
  const bgG = 0x0a;
  const bgB = 0x0c;

  // 2x2 supersampling for crisp edges at every density
  const offsets = [0.25, 0.75];
  for (let y = 0; y < size; y += 1) {
    for (let x = 0; x < size; x += 1) {
      let acc = 0;
      for (const oy of offsets) {
        for (const ox of offsets) {
          const nx = ((x + ox) / size) * 24.0;
          const ny = ((y + oy) / size) * 24.0;
          acc += qavahMarkAlpha(nx, ny);
        }
      }
      const alpha = acc / 4.0;
      const idx = (y * size + x) * 4;
      rgba[idx] = Math.round(bgR + (255 - bgR) * alpha);
      rgba[idx + 1] = Math.round(bgG + (255 - bgG) * alpha);
      rgba[idx + 2] = Math.round(bgB + (255 - bgB) * alpha);
      rgba[idx + 3] = 255;
    }
  }
  return encodePngRgba(size, size, rgba);
}

const targets = [
  { rel: 'apps/mobile/android/app/src/main/res/mipmap-mdpi/ic_launcher.png', size: 48 },
  { rel: 'apps/mobile/android/app/src/main/res/mipmap-hdpi/ic_launcher.png', size: 72 },
  { rel: 'apps/mobile/android/app/src/main/res/mipmap-xhdpi/ic_launcher.png', size: 96 },
  { rel: 'apps/mobile/android/app/src/main/res/mipmap-xxhdpi/ic_launcher.png', size: 144 },
  { rel: 'apps/mobile/android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png', size: 192 },
  { rel: 'apps/mobile/assets/branding/qavah_play_icon_512.png', size: 512 },
];

for (const t of targets) {
  const fullPath = resolve(repoRoot, t.rel);
  mkdirSync(dirname(fullPath), { recursive: true });
  const png = renderIconPng(t.size);
  writeFileSync(fullPath, png);
  console.log(`Generated ${t.rel} (${t.size}x${t.size}, ${png.length} bytes)`);
}
