import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_core/qavah_core.dart';
import 'package:qavah_mobile/app/app.dart';
import 'package:qavah_mobile/app/providers.dart';
import 'package:qavah_mobile/core/firebase/firebase_bootstrap.dart';
import 'package:qavah_mobile/core/observability/crash_reporter.dart';
import 'package:qavah_mobile/features/auth/data/auth_repository.dart';
import 'package:qavah_mobile/features/onboarding/presentation/qavah_intro_flow.dart';

const String _rawEnvironment = String.fromEnvironment(
  'QAVAH_ENV',
  defaultValue: 'dev',
);

const bool _useFirebaseEmulators = bool.fromEnvironment(
  'USE_FIREBASE_EMULATORS',
  defaultValue: false,
);

const String _googleServerClientId = String.fromEnvironment(
  'GOOGLE_OAUTH_CLIENT_ID_WEB',
  defaultValue: '',
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final environment = QavahEnvironment.fromKey(_rawEnvironment);
  final bootstrapResult = await FirebaseBootstrap.initialize(
    environment: environment,
    useEmulators: _useFirebaseEmulators,
  );

  await QavahCrashReporter.installGlobalHandlers(
    firebaseConfigured: bootstrapResult.isConfigured,
    environment: environment.name,
  );

  final authRepository = bootstrapResult.isConfigured
      ? FirebaseAuthRepository(
          googleServerClientId: _googleServerClientId.isEmpty
              ? null
              : _googleServerClientId,
        )
      : null;

  runApp(
    ProviderScope(
      overrides: [
        firebaseBootstrapProvider.overrideWithValue(bootstrapResult),
        authRepositoryProvider.overrideWithValue(authRepository),
        showLaunchIntroProvider.overrideWithValue(true),
      ],
      child: const QavahApp(),
    ),
  );
}
