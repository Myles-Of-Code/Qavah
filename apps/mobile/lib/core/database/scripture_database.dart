import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/sqlite3.dart' as sq;

/// Read-only bundled SQLite reference database holding verified KJV (66 books,
/// 31,102 verses + FTS5) and verified Strong's Hebrew & Greek Lexicon (14,197
/// entries + FTS5).
class ScriptureDatabase {
  ScriptureDatabase._(this._db);

  static const String assetPath = 'assets/db/qavah_scripture.db.gz';
  static const int expectedDbVersion = 1;

  final sq.Database _db;

  /// Decompresses `assets/db/qavah_scripture.db.gz` once into app support
  /// storage (verified by version stamp) and opens it read-only.
  static Future<ScriptureDatabase> openFromAsset({AssetBundle? bundle}) async {
    final dir = await getApplicationSupportDirectory();
    final dbFile = File(
      p.join(dir.path, 'qavah_scripture_v$expectedDbVersion.db'),
    );

    if (!await dbFile.exists() || await dbFile.length() == 0) {
      final data = await (bundle ?? rootBundle).load(assetPath);
      final gzBytes = data.buffer.asUint8List(
        data.offsetInBytes,
        data.lengthInBytes,
      );
      final rawBytes = gzip.decode(gzBytes);
      await dbFile.writeAsBytes(rawBytes, flush: true);
    }

    final db = sq.sqlite3.open(dbFile.path, mode: sq.OpenMode.readOnly);
    return ScriptureDatabase._(db);
  }

  /// Opens a pre-extracted `.db` file directly (used in unit/integration tests).
  factory ScriptureDatabase.openFile(String filePath) {
    final db = sq.sqlite3.open(filePath, mode: sq.OpenMode.readOnly);
    return ScriptureDatabase._(db);
  }

  sq.Database get raw => _db;

  void close() => _db.close();
}
