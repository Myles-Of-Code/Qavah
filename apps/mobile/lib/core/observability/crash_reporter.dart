import 'dart:async';

import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

/// Privacy-first crash and error reporter for Qavah.
///
/// Guarantees:
/// - Never attaches user journals, mood notes, prayer bodies, or emails.
/// - Scrubs emails, bearer tokens, Firebase UIDs, and long user text snippets
///   before forwarding diagnostic messages to Firebase Crashlytics.
/// - Automatically disables Crashlytics collection in debug mode or when
///   Firebase is unconfigured (e.g. unit/widget tests or CI).
class QavahCrashReporter {
  QavahCrashReporter._();

  static final RegExp _emailPattern = RegExp(
    r'[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}',
  );
  static final RegExp _bearerPattern = RegExp(
    r'Bearer\s+[A-Za-z0-9\-._~+/]+=*',
    caseSensitive: false,
  );
  static final RegExp _uidPattern = RegExp(
    r'\b(?:uid|userId|authorUid)\s*[:=]\s*[^\s,)}\]]+',
    caseSensitive: false,
  );
  static final RegExp _privateFieldPattern = RegExp(
    r'\b(?:journal|reflection|prayerBody|moodNote)\s*[:=]\s*[^,\n}]+',
    caseSensitive: false,
  );

  static bool _enabled = false;

  /// Scrubs PII and private spiritual text from diagnostic strings.
  static String scrubMessage(String raw) {
    var sanitized = raw
        .replaceAll(_emailPattern, '[REDACTED_EMAIL]')
        .replaceAll(_bearerPattern, 'Bearer [REDACTED_TOKEN]')
        .replaceAll(_uidPattern, 'uid=[REDACTED_UID]')
        .replaceAll(_privateFieldPattern, '[REDACTED_PRIVATE_CONTENT]');
    if (sanitized.length > 400) {
      sanitized = '${sanitized.substring(0, 400)}…[TRUNCATED]';
    }
    return sanitized;
  }

  /// Configures Firebase Crashlytics and registers global Flutter & platform handlers.
  static Future<void> installGlobalHandlers({
    required bool firebaseConfigured,
    required String environment,
    FirebaseCrashlytics? crashlytics,
  }) async {
    _enabled = firebaseConfigured && !kDebugMode && !kIsWeb;

    FirebaseCrashlytics? instance;
    if (firebaseConfigured && !kIsWeb) {
      try {
        instance = crashlytics ?? FirebaseCrashlytics.instance;
        await instance.setCrashlyticsCollectionEnabled(_enabled);
        await instance.setCustomKey('qavah_env', environment);
      } catch (_) {
        _enabled = false;
        instance = null;
      }
    }

    final previousFlutterError = FlutterError.onError;
    FlutterError.onError = (FlutterErrorDetails details) {
      if (_enabled && instance != null) {
        final scrubbed = FlutterErrorDetails(
          exception: scrubMessage(details.exceptionAsString()),
          stack: details.stack,
          library: details.library,
          context: details.context,
        );
        unawaited(instance.recordFlutterFatalError(scrubbed));
      } else {
        previousFlutterError?.call(details);
      }
    };

    PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
      if (_enabled && instance != null) {
        unawaited(
          instance.recordError(
            scrubMessage(error.toString()),
            stack,
            fatal: true,
          ),
        );
        return true;
      }
      return false;
    };
  }

  /// Records a non-fatal exception with PII scrubbed.
  static Future<void> recordNonFatal(
    Object error,
    StackTrace stack, {
    String? reason,
  }) async {
    if (!_enabled) return;
    try {
      await FirebaseCrashlytics.instance.recordError(
        scrubMessage(error.toString()),
        stack,
        reason: reason == null ? null : scrubMessage(reason),
        fatal: false,
      );
    } catch (_) {
      // Never throw from error reporting.
    }
  }
}
