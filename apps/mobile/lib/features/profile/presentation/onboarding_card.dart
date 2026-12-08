import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_mobile/app/feature_providers.dart';
import 'package:qavah_mobile/app/providers.dart';
import 'package:qavah_mobile/core/database/qavah_database.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';
import 'package:qavah_mobile/core/theme/qavah_typography.dart';
import 'package:qavah_mobile/core/widgets/qavah_card.dart';
import 'package:qavah_mobile/core/widgets/qavah_pill_button.dart';

/// Optional, non-blocking profile completion card shown once to new accounts.
///
/// Requests zero upfront OS permissions and inserts zero fake spiritual data.
class OnboardingProfileCard extends ConsumerStatefulWidget {
  const OnboardingProfileCard({super.key});

  @override
  ConsumerState<OnboardingProfileCard> createState() =>
      _OnboardingProfileCardState();
}

class _OnboardingProfileCardState extends ConsumerState<OnboardingProfileCard> {
  final _nameController = TextEditingController();
  DateTime? _dob;
  bool _saving = false;
  bool _prefilled = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _save({required bool skipped}) async {
    setState(() => _saving = true);
    try {
      final db = ref.read(qavahDatabaseProvider);
      final uid = ref.read(activeUserIdProvider);
      final authUser = ref.read(authUserProvider).value;
      final now = DateTime.now().toUtc().millisecondsSinceEpoch;
      final name = skipped
          ? (authUser?.displayName ?? '').trim()
          : _nameController.text.trim();
      final dobIso = skipped || _dob == null
          ? null
          : '${_dob!.year.toString().padLeft(4, '0')}-'
                '${_dob!.month.toString().padLeft(2, '0')}-'
                '${_dob!.day.toString().padLeft(2, '0')}';

      await db
          .into(db.userProfiles)
          .insertOnConflictUpdate(
            UserProfilesCompanion(
              id: Value(uid),
              userId: Value(uid),
              createdAt: Value(now),
              updatedAt: Value(now),
              displayName: Value(name),
              email: Value(authUser?.email ?? ''),
              dateOfBirthIso: Value(dobIso),
              deletedAt: const Value(null),
            ),
          );
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  Future<void> _pickDob() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _dob ?? DateTime(now.year - 25, now.month, now.day),
      firstDate: DateTime(1920, 1, 1),
      lastDate: now,
    );
    if (picked != null && mounted) {
      setState(() => _dob = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final authUser = ref.watch(authUserProvider).value;
    if (!_prefilled && authUser?.displayName != null) {
      _nameController.text = authUser!.displayName!;
      _prefilled = true;
    }

    return QavahCard(
      key: const Key('onboarding_profile_card'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Welcome to Qavah',
                  style: QavahTypography.titleMd.copyWith(
                    color: colors.onSurface,
                  ),
                ),
              ),
              TextButton(
                onPressed: _saving
                    ? null
                    : () => unawaited(_save(skipped: true)),
                child: Text(
                  'Skip',
                  style: QavahTypography.labelSm.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: QavahSpacing.gutterXs),
          Text(
            'Personalize your greeting. Your schedule, prayers, and journal start completely clean.',
            style: QavahTypography.bodyMd.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterMd),
          TextField(
            controller: _nameController,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(
              labelText: 'Display name',
              hintText: 'How should Qavah greet you?',
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterSm),
          Wrap(
            spacing: QavahSpacing.gutterSm,
            runSpacing: QavahSpacing.gutterSm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              QavahPillButton(
                label: _dob == null
                    ? 'Add date of birth (optional)'
                    : 'DOB: ${_dob!.year}-${_dob!.month.toString().padLeft(2, '0')}-${_dob!.day.toString().padLeft(2, '0')}',
                icon: Icons.cake_outlined,
                variant: QavahPillButtonVariant.secondary,
                compact: true,
                onPressed: _saving ? null : _pickDob,
              ),
              QavahPillButton(
                label: 'Save profile',
                compact: true,
                loading: _saving,
                onPressed: () => unawaited(_save(skipped: false)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
