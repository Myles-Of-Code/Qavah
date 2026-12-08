#!/usr/bin/env node
/**
 * Synthesizes 4 original, gentle, royalty-free (CC0 1.0) Qavah reminder chime
 * WAV files (44.1 kHz, 16-bit PCM mono) and writes identical copies into:
 *   - apps/mobile/assets/audio/   (in-app `just_audio` preview)
 *   - apps/mobile/android/app/src/main/res/raw/  (Android NotificationChannel raw audio)
 */
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
const repoRoot = path.resolve(__dirname, '..');

const assetAudioDir = path.join(repoRoot, 'apps', 'mobile', 'assets', 'audio');
const androidRawDir = path.join(
  repoRoot,
  'apps',
  'mobile',
  'android',
  'app',
  'src',
  'main',
  'res',
  'raw',
);

fs.mkdirSync(assetAudioDir, { recursive: true });
fs.mkdirSync(androidRawDir, { recursive: true });

const SAMPLE_RATE = 44100;

function renderTone(durationSec, notes) {
  const totalSamples = Math.floor(SAMPLE_RATE * durationSec);
  const buffer = new Float64Array(totalSamples);

  for (const note of notes) {
    const startSample = Math.floor(note.start * SAMPLE_RATE);
    const attackSec = note.attack ?? 0.015;
    const decayRate = note.decay ?? 2.8;
    const harmonics = note.harmonics ?? [
      [1.0, 1.0],
      [2.0, 0.28],
      [3.0, 0.08],
    ];

    for (let i = startSample; i < totalSamples; i++) {
      const t = (i - startSample) / SAMPLE_RATE;
      const env =
        (t < attackSec ? t / attackSec : 1.0) * Math.exp(-decayRate * t);
      if (env < 0.0001) continue;

      let sample = 0;
      for (const [mult, weight] of harmonics) {
        sample += weight * Math.sin(2 * Math.PI * note.freq * mult * t);
      }
      buffer[i] += note.gain * env * sample;
    }
  }

  // Soft peak normalization to -3 dBFS so chimes stay calm and never clip
  let peak = 0;
  for (let i = 0; i < totalSamples; i++) {
    const abs = Math.abs(buffer[i]);
    if (abs > peak) peak = abs;
  }
  const scale = peak > 0 ? 0.7 / peak : 1.0;

  // Apply gentle 25ms fade-out tail to eliminate any end click
  const fadeSamples = Math.floor(0.025 * SAMPLE_RATE);
  for (let i = 0; i < fadeSamples; i++) {
    const idx = totalSamples - 1 - i;
    if (idx >= 0) {
      buffer[idx] *= i / fadeSamples;
    }
  }

  return encodeWavPcm16(buffer, scale);
}

function encodeWavPcm16(floatSamples, scale) {
  const numSamples = floatSamples.length;
  const dataByteLength = numSamples * 2;
  const wav = Buffer.alloc(44 + dataByteLength);

  wav.write('RIFF', 0);
  wav.writeUInt32LE(36 + dataByteLength, 4);
  wav.write('WAVE', 8);
  wav.write('fmt ', 12);
  wav.writeUInt32LE(16, 16); // PCM chunk size
  wav.writeUInt16LE(1, 20); // PCM format
  wav.writeUInt16LE(1, 22); // Mono
  wav.writeUInt32LE(SAMPLE_RATE, 24);
  wav.writeUInt32LE(SAMPLE_RATE * 2, 28); // Byte rate
  wav.writeUInt16LE(2, 32); // Block align
  wav.writeUInt16LE(16, 34); // Bits per sample
  wav.write('data', 36);
  wav.writeUInt32LE(dataByteLength, 40);

  for (let i = 0; i < numSamples; i++) {
    const clamped = Math.max(-1, Math.min(1, floatSamples[i] * scale));
    wav.writeInt16LE(Math.round(clamped * 32767), 44 + i * 2);
  }
  return wav;
}

const chimes = {
  gentle_chime: renderTone(1.8, [
    { freq: 523.25, start: 0.0, gain: 0.7, decay: 2.3 }, // C5
    { freq: 783.99, start: 0.22, gain: 0.65, decay: 2.2 }, // G5
    { freq: 1046.5, start: 0.44, gain: 0.45, decay: 2.5 }, // C6
  ]),
  morning_bell: renderTone(2.0, [
    {
      freq: 587.33,
      start: 0.0,
      gain: 0.65,
      decay: 2.1,
      harmonics: [
        [1.0, 1.0],
        [2.0, 0.35],
        [2.99, 0.14],
      ],
    }, // D5
    { freq: 739.99, start: 0.3, gain: 0.6, decay: 2.0 }, // F#5
    { freq: 880.0, start: 0.6, gain: 0.7, decay: 1.9 }, // A5
  ]),
  soft_harp: renderTone(2.2, [
    { freq: 349.23, start: 0.0, gain: 0.55, decay: 1.8, attack: 0.008 }, // F4
    { freq: 440.0, start: 0.13, gain: 0.55, decay: 1.9, attack: 0.008 }, // A4
    { freq: 523.25, start: 0.26, gain: 0.6, decay: 2.0, attack: 0.008 }, // C5
    { freq: 659.25, start: 0.39, gain: 0.6, decay: 2.0, attack: 0.008 }, // E5
    { freq: 783.99, start: 0.52, gain: 0.5, decay: 1.9, attack: 0.008 }, // G5
  ]),
  quiet_bowl: renderTone(2.4, [
    {
      freq: 396.0,
      start: 0.0,
      gain: 0.8,
      decay: 1.4,
      attack: 0.06,
      harmonics: [
        [1.0, 1.0],
        [2.003, 0.22],
        [2.756, 0.1],
      ],
    },
    { freq: 594.0, start: 0.04, gain: 0.28, decay: 1.6, attack: 0.08 },
  ]),
};

for (const [name, wav] of Object.entries(chimes)) {
  const assetPath = path.join(assetAudioDir, `${name}.wav`);
  const rawPath = path.join(androidRawDir, `${name}.wav`);
  fs.writeFileSync(assetPath, wav);
  fs.writeFileSync(rawPath, wav);
  console.log(`Generated ${name}.wav (${(wav.length / 1024).toFixed(1)} KB)`);
}
