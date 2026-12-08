/**
 * Reproducible builder for Qavah's read-only offline Scripture & Strong's
 * Concordance SQLite database (`apps/mobile/assets/db/qavah_scripture.db.gz`).
 *
 * Verified upstream sources:
 * 1. KJV 1769 (66 books, 1,189 chapters, 31,102 verses):
 *    https://github.com/scrollmapper/bible_databases (MIT License)
 * 2. Strong's Hebrew & Greek Dictionaries (14,000+ entries):
 *    https://github.com/openscriptures/strongs (CC-BY-SA; James Strong 1890/1894 PD)
 *
 * Usage (Node 22.5+ / Node 24 built-in node:sqlite):
 *   node scripts/build_scripture_db.mjs
 */

import { mkdirSync, writeFileSync, unlinkSync, statSync, readFileSync } from 'node:fs';
import { dirname, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';
import { gzipSync } from 'node:zlib';
import vm from 'node:vm';
import { DatabaseSync } from 'node:sqlite';

const __dirname = dirname(fileURLToPath(import.meta.url));
const repoRoot = resolve(__dirname, '..');
const dbDir = resolve(repoRoot, 'apps/mobile/assets/db');
const licDir = resolve(repoRoot, 'apps/mobile/assets/data/licenses');
const tempDbPath = resolve(dbDir, 'qavah_scripture.db');
const gzDbPath = resolve(dbDir, 'qavah_scripture.db.gz');

mkdirSync(dbDir, { recursive: true });
mkdirSync(licDir, { recursive: true });

async function fetchText(url) {
  const res = await fetch(url, {
    headers: { 'User-Agent': 'qavah-scripture-builder/1.0' },
  });
  if (!res.ok) {
    throw new Error(`HTTP ${res.status} fetching ${url}`);
  }
  return res.text();
}

function evalDictionaryJs(jsSource, varName) {
  const sandbox = { module: { exports: {} }, exports: {} };
  vm.createContext(sandbox);
  vm.runInContext(
    `${jsSource}\n;globalThis.__exported = typeof ${varName} !== 'undefined' ? ${varName} : module.exports;`,
    sandbox,
  );
  if (!sandbox.__exported || typeof sandbox.__exported !== 'object') {
    throw new Error(`Failed to extract dictionary variable ${varName}`);
  }
  return sandbox.__exported;
}

console.log('1. Downloading verified upstream licences and datasets...');
const [scrollmapperLic, kjvRaw, hebrewJs, greekJs] = await Promise.all([
  fetchText(
    'https://raw.githubusercontent.com/scrollmapper/bible_databases/master/LICENSE',
  ),
  fetchText(
    'https://raw.githubusercontent.com/scrollmapper/bible_databases/master/formats/json/KJV.json',
  ),
  fetchText(
    'https://raw.githubusercontent.com/openscriptures/strongs/master/hebrew/strongs-hebrew-dictionary.js',
  ),
  fetchText(
    'https://raw.githubusercontent.com/openscriptures/strongs/master/greek/strongs-greek-dictionary.js',
  ),
]);

writeFileSync(resolve(licDir, 'LICENSE-scrollmapper-MIT.txt'), scrollmapperLic, 'utf8');
writeFileSync(
  resolve(licDir, 'LICENSE-openscriptures-strongs-CC-BY-SA.txt'),
  [
    'Open Scriptures Strong\'s Hebrew & Greek Dictionaries',
    'Source: https://github.com/openscriptures/strongs',
    'License: Creative Commons Attribution-ShareAlike (CC-BY-SA)',
    'Underlying Work: James Strong, S.T.D., LL.D., Exhaustive Concordance (1890/1894, Public Domain).',
    'Digital JSON editions Copyright 2009-2010 Open Scriptures.',
  ].join('\n') + '\n',
  'utf8',
);

const kjv = JSON.parse(kjvRaw);
const hebrewDict = evalDictionaryJs(hebrewJs, 'strongsHebrewDictionary');
const greekDict = evalDictionaryJs(greekJs, 'strongsGreekDictionary');

// Canonical book name normalization for consistent display
const canonicalBookNames = [
  'Genesis', 'Exodus', 'Leviticus', 'Numbers', 'Deuteronomy', 'Joshua', 'Judges',
  'Ruth', '1 Samuel', '2 Samuel', '1 Kings', '2 Kings', '1 Chronicles', '2 Chronicles',
  'Ezra', 'Nehemiah', 'Esther', 'Job', 'Psalms', 'Proverbs', 'Ecclesiastes',
  'Song of Solomon', 'Isaiah', 'Jeremiah', 'Lamentations', 'Ezekiel', 'Daniel',
  'Hosea', 'Joel', 'Amos', 'Obadiah', 'Jonah', 'Micah', 'Nahum', 'Habakkuk',
  'Zephaniah', 'Haggai', 'Zechariah', 'Malachi',
  'Matthew', 'Mark', 'Luke', 'John', 'Acts', 'Romans', '1 Corinthians',
  '2 Corinthians', 'Galatians', 'Ephesians', 'Philippians', 'Colossians',
  '1 Thessalonians', '2 Thessalonians', '1 Timothy', '2 Timothy', 'Titus',
  'Philemon', 'Hebrews', 'James', '1 Peter', '2 Peter', '1 John', '2 John',
  '3 John', 'Jude', 'Revelation',
];

if (!Array.isArray(kjv.books) || kjv.books.length !== 66) {
  throw new Error(`Expected 66 books in KJV.json, got ${kjv.books?.length}`);
}

try {
  unlinkSync(tempDbPath);
} catch {
  // Ignore if not present
}

console.log('2. Building SQLite database + FTS5 indexes...');
const db = new DatabaseSync(tempDbPath);
db.exec(`
  PRAGMA journal_mode = OFF;
  PRAGMA synchronous = OFF;
  PRAGMA page_size = 4096;

  CREATE TABLE meta (
    key TEXT PRIMARY KEY,
    value TEXT NOT NULL
  );

  CREATE TABLE books (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    testament TEXT NOT NULL,
    chapter_count INTEGER NOT NULL
  );

  CREATE TABLE verses (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    translation TEXT NOT NULL,
    book_id INTEGER NOT NULL,
    chapter INTEGER NOT NULL,
    verse INTEGER NOT NULL,
    text TEXT NOT NULL,
    UNIQUE(translation, book_id, chapter, verse)
  );

  CREATE INDEX idx_verses_lookup ON verses(translation, book_id, chapter, verse);

  CREATE VIRTUAL TABLE verses_fts USING fts5(
    text,
    content='verses',
    content_rowid='id',
    tokenize='unicode61 remove_diacritics 1'
  );

  CREATE TABLE strongs_entries (
    strongs_id TEXT PRIMARY KEY,
    language TEXT NOT NULL,
    lemma TEXT NOT NULL,
    translit TEXT NOT NULL,
    pronunciation TEXT NOT NULL,
    strongs_def TEXT NOT NULL,
    kjv_def TEXT NOT NULL,
    derivation TEXT NOT NULL
  );

  CREATE VIRTUAL TABLE strongs_fts USING fts5(
    strongs_id,
    translit,
    strongs_def,
    kjv_def,
    content='strongs_entries',
    tokenize='unicode61 remove_diacritics 1'
  );

  CREATE TABLE verse_strongs_links (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    book_id INTEGER NOT NULL,
    chapter INTEGER NOT NULL,
    verse INTEGER NOT NULL,
    word_token TEXT NOT NULL,
    strongs_id TEXT NOT NULL,
    editorial_note TEXT NOT NULL
  );

  CREATE INDEX idx_verse_strongs_lookup ON verse_strongs_links(book_id, chapter, verse);

  CREATE TABLE daily_scriptures (
    day_index INTEGER PRIMARY KEY,
    book_id INTEGER NOT NULL,
    chapter INTEGER NOT NULL,
    verse_start INTEGER NOT NULL,
    verse_end INTEGER NOT NULL,
    theme TEXT NOT NULL
  );
`);

const insertBook = db.prepare(
  'INSERT INTO books (id, name, testament, chapter_count) VALUES (?, ?, ?, ?)',
);
const insertVerse = db.prepare(
  'INSERT INTO verses (translation, book_id, chapter, verse, text) VALUES (?, ?, ?, ?, ?)',
);

let totalChapters = 0;
let totalVerses = 0;

db.exec('BEGIN');
for (let i = 0; i < kjv.books.length; i++) {
  const bookId = i + 1;
  const bookObj = kjv.books[i];
  const name = canonicalBookNames[i];
  const testament = bookId <= 39 ? 'OT' : 'NT';
  const chapters = bookObj.chapters ?? [];
  insertBook.run(bookId, name, testament, chapters.length);
  totalChapters += chapters.length;

  for (const ch of chapters) {
    const chNum = Number(ch.chapter);
    for (const v of ch.verses ?? []) {
      const vNum = Number(v.verse);
      const cleanText = String(v.text ?? '').replace(/\s+/g, ' ').trim();
      insertVerse.run('KJV', bookId, chNum, vNum, cleanText);
      totalVerses++;
    }
  }
}
db.exec('COMMIT');

if (totalChapters !== 1189 || totalVerses !== 31102) {
  throw new Error(
    `KJV integrity check failed: chapters=${totalChapters} (expected 1189), verses=${totalVerses} (expected 31102)`,
  );
}

console.log(`   Inserted KJV: 66 books, ${totalChapters} chapters, ${totalVerses} verses.`);

// Populate Strong's Hebrew & Greek Lexicon
const insertStrongs = db.prepare(`
  INSERT INTO strongs_entries (
    strongs_id, language, lemma, translit, pronunciation, strongs_def, kjv_def, derivation
  ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)
`);

let hebrewCount = 0;
let greekCount = 0;

db.exec('BEGIN');
for (const [key, entry] of Object.entries(hebrewDict)) {
  if (!key.startsWith('H')) continue;
  insertStrongs.run(
    key,
    'Hebrew',
    String(entry.lemma ?? '').trim(),
    String(entry.xlit ?? '').trim(),
    String(entry.pron ?? '').trim(),
    String(entry.strongs_def ?? '').trim(),
    String(entry.kjv_def ?? '').trim(),
    String(entry.derivation ?? '').trim(),
  );
  hebrewCount++;
}

for (const [key, entry] of Object.entries(greekDict)) {
  if (!key.startsWith('G')) continue;
  insertStrongs.run(
    key,
    'Greek',
    String(entry.lemma ?? '').trim(),
    String(entry.translit ?? entry.xlit ?? '').trim(),
    String(entry.pron ?? '').trim(),
    String(entry.strongs_def ?? '').trim(),
    String(entry.kjv_def ?? '').trim(),
    String(entry.derivation ?? '').trim(),
  );
  greekCount++;
}
db.exec('COMMIT');

console.log(`   Inserted Strong's Lexicon: ${hebrewCount} Hebrew + ${greekCount} Greek entries.`);

// Verified anchor verse-to-Strong's mappings (distinct editorial note separate from Strong's dictionary def)
const verifiedLinks = [
  [23, 40, 31, 'wait', 'H6960', 'Qavah expresses active, expectant waiting—binding oneself to God in hope.'],
  [23, 40, 31, 'strength', 'H3581', 'Capacity and fortitude renewed by the Lord rather than human effort alone.'],
  [23, 26, 3, 'peace', 'H7965', 'Shalom conveys wholeness, soundness, and quiet rest anchored in trust.'],
  [19, 23, 1, 'shepherd', 'H7462', 'Raah depicts attentive tending, guiding, and caring for the flock.'],
  [19, 27, 14, 'Wait', 'H6960', 'Expectant endurance that strengthens the heart while awaiting God.'],
  [19, 34, 18, 'nigh', 'H7138', 'Qarob emphasizes God’s nearness to the brokenhearted in grief.'],
  [19, 28, 7, 'strength', 'H5797', 'Oz denotes steadfast might and refuge found in the Lord.'],
  [40, 11, 28, 'rest', 'G373', 'Anapauo signifies refreshing pause and relief from heavy burdens.'],
  [43, 1, 1, 'Word', 'G3056', 'Logos refers to the eternal divine Word revealed in Christ.'],
  [43, 3, 16, 'loved', 'G25', 'Agapao speaks of self-giving, covenantal love.'],
  [43, 15, 5, 'abideth', 'G3306', 'Meno invites steady, ongoing remaining in Christ.'],
  [49, 2, 8, 'grace', 'G5485', 'Charis is God’s unmerited favor and enabling kindness.'],
  [50, 4, 6, 'prayer', 'G4335', 'Proseuche denotes reverent communion directed toward God.'],
  [50, 4, 7, 'peace', 'G1515', 'Eirene is the guarding peace of God that steadies heart and mind.'],
  [59, 1, 5, 'wisdom', 'G4678', 'Sophia is practical spiritual discernment generously given by God.'],
];

const insertLink = db.prepare(`
  INSERT INTO verse_strongs_links (book_id, chapter, verse, word_token, strongs_id, editorial_note)
  VALUES (?, ?, ?, ?, ?, ?)
`);

db.exec('BEGIN');
for (const row of verifiedLinks) {
  insertLink.run(...row);
}
db.exec('COMMIT');

// Curated daily KJV scriptures (rotated cleanly across the year; all verified against verses table)
const dailyScriptures = [
  [23, 40, 31, 31, 'Strength in waiting'],
  [19, 23, 1, 3, 'Still waters'],
  [50, 4, 6, 7, 'Peace in prayer'],
  [40, 11, 28, 29, 'Rest for the weary'],
  [59, 1, 5, 5, 'Wisdom & clarity'],
  [23, 26, 3, 3, 'Steadfast peace'],
  [19, 27, 14, 14, 'Courage in waiting'],
  [19, 34, 18, 18, 'Nearness in sorrow'],
  [43, 15, 5, 5, 'Abiding in Christ'],
  [20, 3, 5, 6, 'Trusting direction'],
  [19, 46, 10, 10, 'Stillness before God'],
  [25, 3, 22, 23, 'New morning mercies'],
  [19, 91, 1, 2, 'Refuge & shelter'],
  [45, 8, 28, 28, 'Purpose in all things'],
  [19, 119, 105, 105, 'Lamp unto my feet'],
  [23, 41, 10, 10, 'Fear not'],
  [19, 121, 1, 2, 'Help from the Lord'],
  [45, 12, 12, 12, 'Constant in prayer'],
  [52, 5, 16, 18, 'Rejoice & give thanks'],
  [19, 51, 10, 10, 'A clean heart'],
  [19, 37, 4, 5, 'Delight in the Lord'],
  [43, 14, 27, 27, 'Christ’s peace'],
  [58, 4, 16, 16, 'Throne of grace'],
  [19, 62, 5, 6, 'Wait upon God'],
  [23, 30, 15, 15, 'Quietness & confidence'],
  [19, 103, 1, 3, 'Bless the Lord'],
  [45, 15, 13, 13, 'God of hope'],
  [19, 139, 23, 24, 'Search my heart'],
  [60, 5, 7, 7, 'Casting every care'],
  [24, 29, 11, 13, 'Seeking wholeheartedly'],
  [19, 28, 7, 7, 'Strength & shield'],
];

const verifyVerse = db.prepare(
  'SELECT COUNT(*) AS c FROM verses WHERE translation = ? AND book_id = ? AND chapter = ? AND verse BETWEEN ? AND ?',
);
const insertDaily = db.prepare(
  'INSERT INTO daily_scriptures (day_index, book_id, chapter, verse_start, verse_end, theme) VALUES (?, ?, ?, ?, ?, ?)',
);

db.exec('BEGIN');
for (let i = 0; i < dailyScriptures.length; i++) {
  const [b, c, vs, ve, theme] = dailyScriptures[i];
  const check = verifyVerse.get('KJV', b, c, vs, ve);
  if (check.c !== ve - vs + 1) {
    throw new Error(`Daily scripture verification failed for ${b} ${c}:${vs}-${ve}`);
  }
  insertDaily.run(i, b, c, vs, ve, theme);
}
db.exec('COMMIT');

// Build FTS5 indexes
console.log('3. Populating FTS5 full-text search indexes...');
db.exec(`
  INSERT INTO verses_fts(verses_fts) VALUES('rebuild');
  INSERT INTO strongs_fts(strongs_fts) VALUES('rebuild');
`);

const insertMeta = db.prepare('INSERT INTO meta (key, value) VALUES (?, ?)');
insertMeta.run('db_version', '1');
insertMeta.run('translations', 'KJV');
insertMeta.run('kjv_source', 'scrollmapper/bible_databases (MIT License; KJV 1769 Public Domain)');
insertMeta.run('strongs_source', 'openscriptures/strongs (CC-BY-SA; James Strong 1890/1894 PD)');
insertMeta.run('verse_count', String(totalVerses));
insertMeta.run('strongs_count', String(hebrewCount + greekCount));

db.exec('VACUUM;');
db.close();

console.log('4. Compressing database asset (gzip)...');
const rawBytes = readFileSync(tempDbPath);
const gzBytes = gzipSync(rawBytes, { level: 9 });
writeFileSync(gzDbPath, gzBytes);
unlinkSync(tempDbPath);

console.log(
  `Done! Raw SQLite: ${(rawBytes.length / 1024 / 1024).toFixed(2)} MB -> ` +
  `Bundled gzip asset: ${(gzBytes.length / 1024 / 1024).toFixed(2)} MB (${gzDbPath})`,
);
