import 'package:material_ui/material_ui.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';
import 'package:qavah_mobile/core/theme/qavah_typography.dart';

enum QavahLegalDocumentType {
  privacyPolicy('Privacy Policy', 'Legal-Review Draft · Dec 2026'),
  termsOfService('Terms of Service', 'Legal-Review Draft · Dec 2026'),
  supportAndDeletion(
    'Support & Data Deletion',
    'Self-Service & Play Compliance',
  );

  const QavahLegalDocumentType(this.title, this.subtitle);

  final String title;
  final String subtitle;
}

/// Offline-available Monochrome Editorial modal reader for Qavah's legal & support docs.
Future<void> showQavahLegalDocumentSheet(
  BuildContext context,
  QavahLegalDocumentType type,
) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) => _LegalDocumentSheet(type: type),
  );
}

class _LegalSection {
  const _LegalSection(this.heading, this.body);

  final String heading;
  final String body;
}

const _privacySections = <_LegalSection>[
  _LegalSection(
    '1. Spiritual Privacy First',
    'Your personal prayers, fasting notes, mood check-ins, and journal reflections belong strictly to you. Qavah never sells personal data, never displays third-party ads, and never allows Qavah administrators or moderators to read private user journals, moods, or personal prayers.',
  ),
  _LegalSection(
    '2. Private Journal (Device-Local Default)',
    'Private Journal entries are stored strictly on your device in local SQLite storage by default. Cloud backup is OFF until you explicitly enable "Private journal cloud backup" in Settings. Even when enabled, Firestore Security Rules restrict access strictly to your authenticated UID.',
  ),
  _LegalSection(
    '3. Offline KJV & Opt-In AI Reflections',
    'All 66 books of KJV 1769 Scripture and Strong’s Hebrew & Greek lexicon run 100% offline. Bible verses are never generated or altered by AI. Optional AI pastoral reflections in Mood & Word are OFF by default and, if enabled, transmit only mood label, 1–10 intensity, and canonical Scripture reference — never journal text or identity.',
  ),
  _LegalSection(
    '4. Prayer Circle Anonymity',
    'Anonymous Prayer Circle requests strip your UID and display name from public circle documents server-side. Moderators review reported tickets without seeing anonymous author identities.',
  ),
  _LegalSection(
    '5. Permissions & Crash Diagnostics',
    'Notification, exact alarm, biometric, and calendar permissions are requested strictly just-in-time. Release crash reports scrub emails, auth tokens, UIDs, and private spiritual text before sending anonymized stack traces to Firebase Crashlytics.',
  ),
  _LegalSection(
    '6. Export & Permanent Deletion',
    'Export your complete personal data archive as JSON anytime in Settings. Deleting your account cancels all local reminder alarms, wipes the Android Home-Screen Widget snapshot, purges local SQLite data, erases cloud records, and permanently deletes your Firebase Auth account.',
  ),
];

const _termsSections = <_LegalSection>[
  _LegalSection(
    '1. Spiritual Companion — Not Medical Advice',
    'Qavah is a Christian devotional companion for Scripture reading, prayer schedules, fasting logs, journaling, and community prayer support. It is not a medical, psychological, or emergency crisis service. Consult a healthcare professional before fasting, and contact emergency services immediately in a crisis.',
  ),
  _LegalSection(
    '2. Verified Content & Open Licensing',
    'Scripture text uses verified King James Version (1769, Public Domain / MIT) stored verbatim and immutable. Word studies use Open Scriptures Strong’s Hebrew & Greek Concordance (CC-BY-SA). Fonts are licensed under SIL OFL 1.1 and reminder chimes are original CC0 audio.',
  ),
  _LegalSection(
    '3. Prayer Circle Community Standards',
    'You agree not to post harassment, hate speech, spam, commercial links, or attempts to de-anonymize anonymous prayer requests. Reported requests may be hidden and abusive accounts suspended; all moderation decisions are logged in immutable server audit records.',
  ),
  _LegalSection(
    '4. Your Ownership & Control',
    'You retain full ownership of all personal prayers, notes, and journal reflections created in Qavah, and may export or permanently delete your data at any time.',
  ),
];

const _supportSections = <_LegalSection>[
  _LegalSection(
    '1. Deleting Your Account In-App',
    'Open Settings → Privacy & Data → Delete account. Qavah immediately cancels all scheduled Android notifications, wipes the Home-Screen Widget snapshot, clears all local SQLite tables, purges your synced Cloud Firestore user data, and permanently deletes your Firebase Authentication account.',
  ),
  _LegalSection(
    '2. Backing Up Before Deleting',
    'Tap Settings → Privacy & Data → Export personal data (JSON) to save a portable backup of your prayers, completions, fasting plans, calendar events, journal entries, saved scriptures, meditations, and mood history.',
  ),
  _LegalSection(
    '3. Reminder & Sync Troubleshooting',
    'If scheduled prayer alarms are delayed by battery optimization, open Settings → Notifications & Permissions to verify notification and exact-alarm permissions. For Calendar Sync, disabling sync lets you explicitly choose whether to keep or remove Qavah-created events.',
  ),
];

class _LegalDocumentSheet extends StatelessWidget {
  const _LegalDocumentSheet({required this.type});

  final QavahLegalDocumentType type;

  List<_LegalSection> get _sections => switch (type) {
    QavahLegalDocumentType.privacyPolicy => _privacySections,
    QavahLegalDocumentType.termsOfService => _termsSections,
    QavahLegalDocumentType.supportAndDeletion => _supportSections,
  };

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (ctx, scrollController) => Material(
        color: colors.background,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(QavahRadii.lg),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                QavahSpacing.pageMargin,
                QavahSpacing.gutterMd,
                QavahSpacing.gutterSm,
                QavahSpacing.gutterSm,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          type.title,
                          style: QavahTypography.headlineMd.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          type.subtitle,
                          style: QavahTypography.labelSm.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close',
                    onPressed: () => Navigator.of(ctx).pop(),
                    icon: Icon(Icons.close, color: colors.onSurface),
                  ),
                ],
              ),
            ),
            Divider(height: 1, color: colors.outlineVariant),
            Expanded(
              child: ListView.separated(
                controller: scrollController,
                padding: const EdgeInsets.all(QavahSpacing.pageMargin),
                itemCount: _sections.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: QavahSpacing.gutterLg),
                itemBuilder: (_, index) {
                  final section = _sections[index];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        section.heading,
                        style: QavahTypography.titleMd.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        section.body,
                        style: QavahTypography.bodyMd.copyWith(
                          color: colors.onSurfaceVariant,
                          height: 1.5,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
