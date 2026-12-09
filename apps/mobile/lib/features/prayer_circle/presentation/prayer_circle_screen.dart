import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qavah_mobile/app/feature_providers.dart';
import 'package:qavah_mobile/app/native_providers.dart';
import 'package:qavah_mobile/app/providers.dart';
import 'package:qavah_mobile/app/router.dart';
import 'package:qavah_mobile/core/native/qavah_haptics.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';
import 'package:qavah_mobile/core/theme/qavah_typography.dart';
import 'package:qavah_mobile/core/widgets/qavah_app_shell.dart';
import 'package:qavah_mobile/core/widgets/qavah_card.dart';
import 'package:qavah_mobile/core/widgets/qavah_chip.dart';
import 'package:qavah_mobile/core/widgets/qavah_pill_button.dart';
import 'package:qavah_mobile/core/widgets/qavah_segmented_tabs.dart';
import 'package:qavah_mobile/core/widgets/qavah_state_views.dart';
import 'package:qavah_mobile/features/prayer_circle/data/prayer_circle_repository.dart';
import 'package:share_plus/share_plus.dart';

/// Prayer Circle screen faithfully implementing `prayer_circle/code.html` with
/// Private Invite Groups, Public Communities, true server-enforced anonymity,
/// shared circle streaks, `I prayed` toggle, and Report/Block safety actions.
class PrayerCircleScreen extends ConsumerStatefulWidget {
  const PrayerCircleScreen({super.key});

  @override
  ConsumerState<PrayerCircleScreen> createState() => _PrayerCircleScreenState();
}

class _PrayerCircleScreenState extends ConsumerState<PrayerCircleScreen> {
  String? _selectedCircleId;
  bool _postAnonymous = true;
  final _requestController = TextEditingController();
  final Set<String> _prayedLocally = <String>{};
  bool _posting = false;

  @override
  void dispose() {
    _requestController.dispose();
    super.dispose();
  }

  void _showSnack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _openCreateCircleSheet() async {
    final result =
        await showModalBottomSheet<({String? circleId, String message})>(
          context: context,
          isScrollControlled: true,
          useSafeArea: true,
          builder: (_) => const _CreateCircleSheet(),
        );
    if (result == null || !mounted) return;
    if (result.circleId != null && result.circleId!.isNotEmpty) {
      setState(() => _selectedCircleId = result.circleId);
    }
    _showSnack(result.message);
  }

  Future<void> _openJoinInviteSheet() async {
    final result =
        await showModalBottomSheet<({String? circleId, String message})>(
          context: context,
          isScrollControlled: true,
          useSafeArea: true,
          builder: (_) => const _JoinInviteSheet(),
        );
    if (result == null || !mounted) return;
    if (result.circleId != null && result.circleId!.isNotEmpty) {
      setState(() => _selectedCircleId = result.circleId);
    }
    _showSnack(result.message);
  }

  Future<void> _shareInviteCode(String circleId, String circleName) async {
    try {
      final code = await ref
          .read(prayerCircleRepositoryProvider)
          .createInviteCode(circleId);
      await SharePlus.instance.share(
        ShareParams(
          text:
              'Join our "$circleName" Prayer Circle in Qavah using invite code: $code',
          subject: 'Qavah Prayer Circle Invite',
        ),
      );
    } catch (e) {
      _showSnack('$e');
    }
  }

  Future<void> _postRequest(String circleId) async {
    final text = _requestController.text.trim();
    if (text.length < 3) {
      _showSnack('Write at least 3 characters to share a prayer request.');
      return;
    }
    setState(() => _posting = true);
    try {
      await ref
          .read(prayerCircleRepositoryProvider)
          .postRequest(
            circleId: circleId,
            body: text,
            isAnonymous: _postAnonymous,
          );
      _requestController.clear();
      unawaited(
        QavahHaptics.confirm(enabled: ref.read(hapticsEnabledProvider)),
      );
      _showSnack(
        _postAnonymous
            ? 'Prayer request shared anonymously.'
            : 'Prayer request shared with circle.',
      );
    } catch (e) {
      _showSnack('$e');
    } finally {
      if (mounted) setState(() => _posting = false);
    }
  }

  Future<void> _openReportDialog(CirclePrayerRequestItem req) async {
    const reasons = [
      'Spam or solicitation',
      'Harassment or unkind speech',
      'Inappropriate content',
      'Privacy concern',
    ];
    final selected = await showModalBottomSheet<String>(
      context: context,
      useSafeArea: true,
      builder: (ctx) {
        final colors = QavahColors.of(ctx);
        return Padding(
          padding: const EdgeInsets.all(QavahSpacing.gutterXl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Report prayer request',
                style: QavahTypography.headlineMd.copyWith(
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: QavahSpacing.gutterSm),
              for (final r in reasons)
                ListTile(title: Text(r), onTap: () => Navigator.of(ctx).pop(r)),
            ],
          ),
        );
      },
    );
    if (selected == null) return;
    try {
      await ref
          .read(prayerCircleRepositoryProvider)
          .reportRequest(
            circleId: req.circleId,
            requestId: req.id,
            reason: selected,
          );
      _showSnack('Thank you — report submitted for moderation review.');
    } catch (e) {
      _showSnack('$e');
    }
  }

  String _relativeTime(DateTime createdAt) {
    final diff = DateTime.now().difference(createdAt);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    if (parts.isEmpty) return 'B';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final circles =
        ref.watch(publicCirclesStreamProvider).value ??
        const <PrayerCircleSummary>[];
    final blockedUsers =
        ref.watch(blockedUsersStreamProvider).value ?? const <String>{};
    final profile = ref.watch(userProfileRowProvider).value;
    final authUser = ref.watch(authUserProvider).value;
    final myDisplayName = (profile?.displayName.isNotEmpty ?? false)
        ? profile!.displayName
        : (authUser?.displayName?.isNotEmpty ?? false)
        ? authUser!.displayName!
        : 'Member';

    final activeCircle = circles.isEmpty
        ? null
        : circles.firstWhere(
            (c) => c.id == _selectedCircleId,
            orElse: () => circles.first,
          );

    final requests = activeCircle == null
        ? const <CirclePrayerRequestItem>[]
        : (ref.watch(circleRequestsStreamProvider(activeCircle.id)).value ??
                  const <CirclePrayerRequestItem>[])
              .where(
                (r) =>
                    r.authorUid == null || !blockedUsers.contains(r.authorUid),
              )
              .toList();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            QavahContextualHeader(
              title: 'Prayer circle',
              onBack: () => context.pop(),
              trailing: [
                QavahIconPillButton(
                  key: const Key('circle_join_invite_button'),
                  icon: Icons.vpn_key_outlined,
                  semanticLabel: 'Join with invite code',
                  onPressed: () => unawaited(_openJoinInviteSheet()),
                ),
                const SizedBox(width: QavahSpacing.gutterXs),
                QavahIconPillButton(
                  key: const Key('circle_create_button'),
                  icon: Icons.add,
                  semanticLabel: 'Create prayer circle',
                  onPressed: () => unawaited(_openCreateCircleSheet()),
                ),
              ],
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  QavahSpacing.pageMargin,
                  QavahSpacing.gutterSm,
                  QavahSpacing.pageMargin,
                  QavahSpacing.gutterXl,
                ),
                children: [
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: QavahSpacing.maxMobileContentWidth,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Prayer | Fasting | Prayer Circle Segmented Tabs
                          QavahSegmentedTabs(
                            labels: const [
                              'Prayer',
                              'Fasting',
                              'Prayer Circle',
                            ],
                            selectedIndex: 2,
                            onSelected: (index) {
                              if (index != 2) {
                                context.go(QavahRoutes.prayer);
                              }
                            },
                          ),
                          const SizedBox(height: QavahSpacing.gutterMd),

                          if (circles.isNotEmpty) ...[
                            Wrap(
                              spacing: QavahSpacing.gutterXs,
                              runSpacing: QavahSpacing.gutterXs,
                              children: [
                                for (final c in circles)
                                  QavahChip(
                                    label: c.name,
                                    icon: c.isPublic
                                        ? Icons.public
                                        : Icons.lock_outline,
                                    selected: c.id == activeCircle?.id,
                                    onTap: () => setState(
                                      () => _selectedCircleId = c.id,
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: QavahSpacing.gutterMd),
                          ],

                          if (activeCircle == null)
                            QavahEmptyState(
                              key: const Key('circle_empty_state'),
                              icon: Icons.groups_outlined,
                              title: 'No prayer circles joined yet',
                              message: 'Create a private invite-only circle for family and friends, start a public community, or redeem an invite code.',
                              actionLabel: 'Create prayer circle',
                              onAction: () =>
                                  unawaited(_openCreateCircleSheet()),
                            )
                          else ...[
                            // Shared Streak Banner (monochrome inverted card)
                            QavahCard(
                              key: const Key('circle_streak_banner'),
                              variant: QavahCardVariant.inverted,
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          activeCircle.name,
                                          style: QavahTypography.labelSm
                                              .copyWith(
                                                color: colors.onPrimary
                                                    .withValues(alpha: 0.78),
                                              ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          '${activeCircle.streakDays}-day circle streak',
                                          style: QavahTypography.tabular(
                                            QavahTypography.headlineLgMobile
                                                .copyWith(
                                                  color: colors.onPrimary,
                                                ),
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          '${activeCircle.memberCount} members · ${activeCircle.isPublic ? 'Public community' : 'Private invite circle'}',
                                          style: QavahTypography.tabular(
                                            QavahTypography.bodyMd.copyWith(
                                              color: colors.onPrimary
                                                  .withValues(alpha: 0.84),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: 'Share invite code',
                                    onPressed: () => unawaited(
                                      _shareInviteCode(
                                        activeCircle.id,
                                        activeCircle.name,
                                      ),
                                    ),
                                    icon: Icon(
                                      Icons.person_add_alt_1_outlined,
                                      color: colors.onPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: QavahSpacing.gutterLg),

                            // Share a Prayer Request (Named or Anonymous)
                            QavahCard(
                              key: const Key('circle_composer_card'),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Text(
                                    'Ask for prayer',
                                    style: QavahTypography.titleMd.copyWith(
                                      color: colors.onSurface,
                                    ),
                                  ),
                                  const SizedBox(height: QavahSpacing.gutterSm),
                                  QavahSegmentedTabs(
                                    key: const Key('circle_identity_tabs'),
                                    labels: const ['Anonymous', 'Use my name'],
                                    selectedIndex: _postAnonymous ? 0 : 1,
                                    onSelected: (idx) => setState(
                                      () => _postAnonymous = idx == 0,
                                    ),
                                  ),
                                  const SizedBox(height: QavahSpacing.gutterMd),
                                  TextField(
                                    key: const Key('circle_request_input'),
                                    controller: _requestController,
                                    maxLines: 3,
                                    textCapitalization:
                                        TextCapitalization.sentences,
                                    decoration: const InputDecoration(
                                      hintText: 'Share what’s on your heart for others to pray over…',
                                    ),
                                  ),
                                  const SizedBox(height: QavahSpacing.gutterSm),
                                  Wrap(
                                    alignment: WrapAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    spacing: QavahSpacing.gutterSm,
                                    runSpacing: QavahSpacing.gutterSm,
                                    children: [
                                      Text(
                                        _postAnonymous
                                            ? 'Posting as Anonymous (identity hidden)'
                                            : 'Posting as $myDisplayName',
                                        style: QavahTypography.labelSm.copyWith(
                                          color: colors.onSurfaceVariant,
                                        ),
                                      ),
                                      QavahPillButton(
                                        key: const Key(
                                          'circle_share_request_button',
                                        ),
                                        label: 'Share request',
                                        compact: true,
                                        loading: _posting,
                                        onPressed: () => unawaited(
                                          _postRequest(activeCircle.id),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: QavahSpacing.gutterXl),

                            // Community Prayer Requests
                            Text(
                              'Pray for someone',
                              style: QavahTypography.headlineMd.copyWith(
                                color: colors.onSurface,
                              ),
                            ),
                            const SizedBox(height: QavahSpacing.gutterMd),

                            if (requests.isEmpty)
                              const QavahEmptyState(
                                icon: Icons.volunteer_activism_outlined,
                                title: 'No prayer requests yet',
                                message: 'Be the first to share a request above—anonymously or with your name.',
                              )
                            else
                              Column(
                                children: [
                                  for (var i = 0; i < requests.length; i++) ...[
                                    _PrayerRequestCard(
                                      request: requests[i],
                                      initials: _initials(
                                        requests[i].authorDisplayName,
                                      ),
                                      relativeTime: _relativeTime(
                                        requests[i].createdAt,
                                      ),
                                      prayed:
                                          requests[i].hasPrayed ||
                                          _prayedLocally.contains(
                                            requests[i].id,
                                          ),
                                      onTogglePrayed: () async {
                                        final req = requests[i];
                                        unawaited(
                                          QavahHaptics.confirm(
                                            enabled: ref.read(
                                              hapticsEnabledProvider,
                                            ),
                                          ),
                                        );
                                        try {
                                          final prayed = await ref
                                              .read(
                                                prayerCircleRepositoryProvider,
                                              )
                                              .togglePrayed(
                                                circleId: req.circleId,
                                                requestId: req.id,
                                              );
                                          if (mounted) {
                                            setState(() {
                                              if (prayed) {
                                                _prayedLocally.add(req.id);
                                              } else {
                                                _prayedLocally.remove(req.id);
                                              }
                                            });
                                          }
                                        } catch (e) {
                                          _showSnack('$e');
                                        }
                                      },
                                      onReport: () => unawaited(
                                        _openReportDialog(requests[i]),
                                      ),
                                      onBlock: requests[i].authorUid == null
                                          ? null
                                          : () async {
                                              final uid = ref.read(
                                                activeUserIdProvider,
                                              );
                                              await ref
                                                  .read(
                                                    prayerCircleRepositoryProvider,
                                                  )
                                                  .blockUser(
                                                    currentUid: uid,
                                                    targetUid:
                                                        requests[i].authorUid!,
                                                  );
                                              _showSnack(
                                                'User blocked. Their posts are now hidden.',
                                              );
                                            },
                                    ),
                                    if (i < requests.length - 1)
                                      const SizedBox(
                                        height: QavahSpacing.gutterSm,
                                      ),
                                  ],
                                ],
                              ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PrayerRequestCard extends StatelessWidget {
  const _PrayerRequestCard({
    required this.request,
    required this.initials,
    required this.relativeTime,
    required this.prayed,
    required this.onTogglePrayed,
    required this.onReport,
    this.onBlock,
  });

  final CirclePrayerRequestItem request;
  final String initials;
  final String relativeTime;
  final bool prayed;
  final VoidCallback onTogglePrayed;
  final VoidCallback onReport;
  final VoidCallback? onBlock;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    return QavahCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: request.isAnonymous
                      ? colors.surfaceContainerHigh
                      : colors.primary,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: request.isAnonymous
                    ? Icon(
                        Icons.visibility_off_outlined,
                        size: 16,
                        color: colors.onSurface,
                      )
                    : Text(
                        initials,
                        style: QavahTypography.labelSm.copyWith(
                          color: colors.onPrimary,
                        ),
                      ),
              ),
              const SizedBox(width: QavahSpacing.gutterSm),
              Expanded(
                child: Text(
                  request.isAnonymous ? 'Anonymous' : request.authorDisplayName,
                  style: QavahTypography.titleMd.copyWith(
                    color: colors.onSurface,
                  ),
                ),
              ),
              Text(
                relativeTime,
                style: QavahTypography.tabular(
                  QavahTypography.labelSm.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
              PopupMenuButton<String>(
                tooltip: 'Safety options',
                icon: Icon(
                  Icons.more_horiz,
                  size: 18,
                  color: colors.onSurfaceVariant,
                ),
                onSelected: (choice) {
                  if (choice == 'report') onReport();
                  if (choice == 'block') onBlock?.call();
                },
                itemBuilder: (ctx) => [
                  const PopupMenuItem(
                    value: 'report',
                    child: Text('Report request'),
                  ),
                  if (onBlock != null)
                    const PopupMenuItem(
                      value: 'block',
                      child: Text('Block user'),
                    ),
                ],
              ),
            ],
          ),
          const SizedBox(height: QavahSpacing.gutterSm),
          Text(
            request.body,
            style: QavahTypography.bodyMd.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterMd),
          QavahPillButton(
            key: Key('circle_pray_btn_${request.id}'),
            label: prayed
                ? 'Prayed (${request.prayedCount})'
                : 'I prayed (${request.prayedCount})',
            icon: prayed ? Icons.check : Icons.volunteer_activism_outlined,
            variant: prayed
                ? QavahPillButtonVariant.primary
                : QavahPillButtonVariant.secondary,
            compact: true,
            onPressed: onTogglePrayed,
          ),
        ],
      ),
    );
  }
}

class _CreateCircleSheet extends ConsumerStatefulWidget {
  const _CreateCircleSheet();

  @override
  ConsumerState<_CreateCircleSheet> createState() => _CreateCircleSheetState();
}

class _CreateCircleSheetState extends ConsumerState<_CreateCircleSheet> {
  final _nameCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  String _visibility = 'private';

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        QavahSpacing.gutterXl,
        QavahSpacing.gutterLg,
        QavahSpacing.gutterXl,
        QavahSpacing.gutterXl + bottomInset,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Create prayer circle',
            style: QavahTypography.headlineMd.copyWith(color: colors.onSurface),
          ),
          const SizedBox(height: QavahSpacing.gutterMd),
          QavahSegmentedTabs(
            labels: const ['Private (Invite)', 'Public'],
            selectedIndex: _visibility == 'public' ? 1 : 0,
            onSelected: (idx) =>
                setState(() => _visibility = idx == 1 ? 'public' : 'private'),
          ),
          const SizedBox(height: QavahSpacing.gutterMd),
          TextField(
            controller: _nameCtrl,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(
              labelText: 'Circle name',
              hintText: 'e.g. Family Watch or Campus Fellowship',
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterMd),
          TextField(
            controller: _descCtrl,
            maxLines: 2,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Purpose (optional)',
              hintText: 'Shared prayer rhythm and encouragement',
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterLg),
          QavahPillButton(
            label: 'Create circle',
            expanded: true,
            onPressed: () async {
              final name = _nameCtrl.text.trim();
              if (name.length < 2) return;
              try {
                final newId = await ref
                    .read(prayerCircleRepositoryProvider)
                    .createCircle(
                      name: name,
                      description: _descCtrl.text,
                      visibility: _visibility,
                    );
                if (context.mounted) {
                  Navigator.of(context)
                      .pop((circleId: newId, message: 'Created "$name".'));
                }
              } catch (e) {
                if (context.mounted) {
                  Navigator.of(context).pop((circleId: null, message: '$e'));
                }
              }
            },
          ),
        ],
      ),
    );
  }
}

class _JoinInviteSheet extends ConsumerStatefulWidget {
  const _JoinInviteSheet();

  @override
  ConsumerState<_JoinInviteSheet> createState() => _JoinInviteSheetState();
}

class _JoinInviteSheetState extends ConsumerState<_JoinInviteSheet> {
  final _codeCtrl = TextEditingController();

  @override
  void dispose() {
    _codeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        QavahSpacing.gutterXl,
        QavahSpacing.gutterLg,
        QavahSpacing.gutterXl,
        QavahSpacing.gutterXl + bottomInset,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Join private circle',
            style: QavahTypography.headlineMd.copyWith(color: colors.onSurface),
          ),
          const SizedBox(height: QavahSpacing.gutterXs),
          Text(
            'Enter the invite code shared by a circle member.',
            style: QavahTypography.bodyMd.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterMd),
          TextField(
            controller: _codeCtrl,
            textCapitalization: TextCapitalization.characters,
            decoration: const InputDecoration(
              labelText: 'Invite code',
              hintText: 'QAV-XXXX-XXXX',
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterLg),
          QavahPillButton(
            label: 'Redeem invite',
            expanded: true,
            onPressed: () async {
              final code = _codeCtrl.text.trim();
              if (code.length < 6) return;
              try {
                final cid = await ref
                    .read(prayerCircleRepositoryProvider)
                    .redeemInviteCode(code);
                if (context.mounted) {
                  Navigator.of(context).pop((
                    circleId: cid,
                    message: 'Joined private prayer circle.',
                  ));
                }
              } catch (e) {
                if (context.mounted) {
                  Navigator.of(context).pop((circleId: null, message: '$e'));
                }
              }
            },
          ),
        ],
      ),
    );
  }
}
