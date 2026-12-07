import 'package:material_ui/material_ui.dart';
import 'package:qavah_core/qavah_core.dart';

void main() {
  runApp(const QavahAdminPlaceholderApp());
}

/// Phase 1 scaffold for the Qavah Administrative Web Panel.
///
/// Authentication, server-verified custom claims, moderation queues,
/// curated content controls, and audit logs are implemented in Phase 7.
class QavahAdminPlaceholderApp extends StatelessWidget {
  const QavahAdminPlaceholderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Qavah Admin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(QavahPalette.lightBackground),
        colorScheme: const ColorScheme.light(
          primary: Color(QavahPalette.lightPrimary),
          onPrimary: Color(QavahPalette.lightOnPrimary),
          surface: Color(QavahPalette.lightBackground),
          onSurface: Color(QavahPalette.lightPrimary),
        ),
      ),
      home: const Scaffold(
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Qavah Admin',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
                ),
                SizedBox(height: 8),
                Text(
                  'Authorized administrators only. Administrative modules are implemented in Phase 7.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(QavahPalette.lightSecondaryText),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
