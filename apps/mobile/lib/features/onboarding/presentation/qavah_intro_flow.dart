import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:qavah_mobile/app/native_providers.dart';
import 'package:qavah_mobile/core/native/permission_service.dart';
import 'package:qavah_mobile/core/theme/qavah_colors.dart';
import 'package:qavah_mobile/core/theme/qavah_tokens.dart';
import 'package:qavah_mobile/core/theme/qavah_typography.dart';
import 'package:qavah_mobile/core/widgets/qavah_card.dart';
import 'package:qavah_mobile/core/widgets/qavah_pill_button.dart';
import 'package:qavah_mobile/widgets/qavah_logo_mark.dart';

/// Controls whether the launch logo intro & first-run welcome walkthrough run.
///
/// Defaults to `true` in production (`main.dart`) and can be overridden to
/// `false` in headless widget tests that directly inspect app routes.
final showLaunchIntroProvider = Provider<bool>((ref) => false);

/// Allows Settings → About to replay the animated intro & permissions flow.
class IntroReplayNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void replay() => state += 1;
}

final introReplayNonceProvider = NotifierProvider<IntroReplayNotifier, int>(
  IntroReplayNotifier.new,
);

/// Lightweight local flag storing whether the user has seen the 3-step
/// graphical welcome & permissions flow (works before Firebase sign-in).
class QavahIntroStorage {
  QavahIntroStorage._();

  static const _fileName = 'qavah_welcome_seen_v1.flag';

  static Future<File?> _flagFile() async {
    if (kIsWeb) return null;
    try {
      final dir = await getApplicationSupportDirectory();
      return File(p.join(dir.path, _fileName));
    } catch (_) {
      return null;
    }
  }

  static Future<bool> hasCompletedWelcome() async {
    final file = await _flagFile();
    if (file == null) return false;
    return file.exists();
  }

  static Future<void> markWelcomeCompleted() async {
    final file = await _flagFile();
    if (file == null) return;
    await file.writeAsString(DateTime.now().toUtc().toIso8601String());
  }
}

enum _LaunchStage { logoIntro, welcomeGuide, completed }

/// Full-screen Monochrome Editorial overlay rendered atop the app on startup:
/// 1. Animated Qavah monogram intro (~1.5s, tap-to-skip supported).
/// 2. First-run 3-step graphical walkthrough:
///    - Meaning of *Qavah* (קָוָה, H6960) + Isaiah 40:31 KJV
///    - What Qavah does (4-pillar graphical showcase)
///    - Permissions setup (Notifications, Exact Alarms, Calendar, Contacts)
class QavahLaunchExperienceHost extends ConsumerStatefulWidget {
  const QavahLaunchExperienceHost({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<QavahLaunchExperienceHost> createState() =>
      _QavahLaunchExperienceHostState();
}

class _QavahLaunchExperienceHostState
    extends ConsumerState<QavahLaunchExperienceHost> {
  late _LaunchStage _stage;
  bool _welcomeAlreadySeen = false;
  bool _forceWelcomeOnReplay = false;
  int _lastReplayNonce = 0;

  @override
  void initState() {
    super.initState();
    final enabled = ref.read(showLaunchIntroProvider);
    _stage = enabled ? _LaunchStage.logoIntro : _LaunchStage.completed;
    if (enabled) {
      unawaited(_loadWelcomeFlag());
    }
  }

  Future<void> _loadWelcomeFlag() async {
    final seen = await QavahIntroStorage.hasCompletedWelcome();
    if (mounted) {
      setState(() => _welcomeAlreadySeen = seen);
    }
  }

  void _onLogoIntroFinished() {
    if (!mounted) return;
    if (_welcomeAlreadySeen && !_forceWelcomeOnReplay) {
      setState(() => _stage = _LaunchStage.completed);
    } else {
      setState(() => _stage = _LaunchStage.welcomeGuide);
    }
  }

  Future<void> _onWelcomeFinished() async {
    await QavahIntroStorage.markWelcomeCompleted();
    if (!mounted) return;
    setState(() {
      _welcomeAlreadySeen = true;
      _forceWelcomeOnReplay = false;
      _stage = _LaunchStage.completed;
    });
  }

  @override
  Widget build(BuildContext context) {
    final replayNonce = ref.watch(introReplayNonceProvider);
    if (replayNonce != _lastReplayNonce) {
      _lastReplayNonce = replayNonce;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        setState(() {
          _forceWelcomeOnReplay = true;
          _stage = _LaunchStage.logoIntro;
        });
      });
    }

    return Stack(
      children: [
        widget.child,
        if (_stage == _LaunchStage.logoIntro)
          Positioned.fill(
            child: QavahLogoIntroScreen(onFinished: _onLogoIntroFinished),
          ),
        if (_stage == _LaunchStage.welcomeGuide)
          Positioned.fill(
            child: QavahWelcomeWalkthroughScreen(
              onCompleted: () => unawaited(_onWelcomeFinished()),
            ),
          ),
      ],
    );
  }
}

/// Animated Monochrome Editorial Qavah monogram intro.
class QavahLogoIntroScreen extends StatefulWidget {
  const QavahLogoIntroScreen({super.key, required this.onFinished});

  final VoidCallback onFinished;

  @override
  State<QavahLogoIntroScreen> createState() => _QavahLogoIntroScreenState();
}

class _QavahLogoIntroScreenState extends State<QavahLogoIntroScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1650),
  );
  Timer? _advanceTimer;
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    _controller.forward();
    _advanceTimer = Timer(const Duration(milliseconds: 1950), _completeOnce);
  }

  void _completeOnce() {
    if (_finished || !mounted) return;
    _finished = true;
    widget.onFinished();
  }

  @override
  void dispose() {
    _advanceTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final badgeScale = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.36, curve: Curves.easeOutBack),
    );
    final ringAnim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.08, 0.60, curve: Curves.easeOutCubic),
    );
    final tailAnim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.42, 0.84, curve: Curves.easeOutCubic),
    );
    final haloAnim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.22, 0.92, curve: Curves.easeOut),
    );
    final textFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.55, 1.0, curve: Curves.easeOut),
    );

    return GestureDetector(
      key: const Key('qavah_logo_intro'),
      onTap: _completeOnce,
      child: Material(
        color: colors.background,
        child: SafeArea(
          child: Center(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                final scale = 0.86 + (0.14 * badgeScale.value);
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 164,
                      height: 164,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Positioned.fill(
                            child: CustomPaint(
                              painter: _QavahIntroHaloPainter(
                                haloProgress: haloAnim.value,
                                haloColor: colors.outlineVariant,
                              ),
                            ),
                          ),
                          Transform.scale(
                            scale: scale,
                            child: Container(
                              width: 108,
                              height: 108,
                              decoration: BoxDecoration(
                                color: colorScheme.primary,
                                borderRadius: BorderRadius.circular(27),
                              ),
                              alignment: Alignment.center,
                              child: CustomPaint(
                                size: const Size.square(60),
                                painter: QavahLogoMarkPainter(
                                  strokeColor: colorScheme.onPrimary,
                                  circleProgress: ringAnim.value,
                                  tailProgress: tailAnim.value,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: QavahSpacing.gutterLg),
                    Opacity(
                      opacity: textFade.value,
                      child: Transform.translate(
                        offset: Offset(0, 12 * (1 - textFade.value)),
                        child: Column(
                          children: [
                            Text(
                              'QAVAH',
                              style: QavahTypography.displayLgMobile.copyWith(
                                color: colors.onSurface,
                                letterSpacing: 6.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'קָוָה · WAIT UPON THE LORD',
                              style: QavahTypography.labelSm.copyWith(
                                color: colors.onSurfaceVariant,
                                letterSpacing: 2.0,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _QavahIntroHaloPainter extends CustomPainter {
  const _QavahIntroHaloPainter({
    required this.haloProgress,
    required this.haloColor,
  });

  final double haloProgress;
  final Color haloColor;

  @override
  void paint(Canvas canvas, Size size) {
    if (haloProgress <= 0) return;
    final center = Offset(size.width / 2, size.height / 2);
    final baseExtent = 108.0 + haloProgress * 44.0;
    final rect = Rect.fromCenter(
      center: center,
      width: baseExtent,
      height: baseExtent,
    );
    final radius = Radius.circular(27.0 + haloProgress * 12.0);
    final haloPaint = Paint()
      ..color = haloColor.withValues(alpha: (1 - haloProgress * 0.7) * 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.25;
    canvas.drawRRect(RRect.fromRectAndRadius(rect, radius), haloPaint);
  }

  @override
  bool shouldRepaint(covariant _QavahIntroHaloPainter oldDelegate) {
    return oldDelegate.haloProgress != haloProgress ||
        oldDelegate.haloColor != haloColor;
  }
}

/// 3-step graphical walkthrough:
/// 1. What *Qavah* (קָוָה) means
/// 2. What Qavah does
/// 3. Permissions setup (Notifications, Exact Alarms, Calendar & Contacts)
class QavahWelcomeWalkthroughScreen extends ConsumerStatefulWidget {
  const QavahWelcomeWalkthroughScreen({super.key, required this.onCompleted});

  final VoidCallback onCompleted;

  @override
  ConsumerState<QavahWelcomeWalkthroughScreen> createState() =>
      _QavahWelcomeWalkthroughScreenState();
}

class _QavahWelcomeWalkthroughScreenState
    extends ConsumerState<QavahWelcomeWalkthroughScreen> {
  final PageController _pageController = PageController();
  int _page = 0;

  bool _notifGranted = false;
  bool _exactAlarmGranted = false;
  bool _calendarGranted = false;
  bool _contactsGranted = false;
  bool _requestingAll = false;

  @override
  void initState() {
    super.initState();
    unawaited(_refreshPermissions());
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _refreshPermissions() async {
    final perm = ref.read(permissionServiceProvider);
    final notif = await perm.checkNotifications();
    final alarm = await perm.isExactAlarmAllowed();
    final cal = await perm.checkCalendar();
    final contacts = await perm.checkContacts();
    if (!mounted) return;
    setState(() {
      _notifGranted = notif == QavahPermissionOutcome.granted;
      _exactAlarmGranted = alarm;
      _calendarGranted = cal == QavahPermissionOutcome.granted;
      _contactsGranted = contacts == QavahPermissionOutcome.granted;
    });
  }

  Future<void> _requestNotification() async {
    final perm = ref.read(permissionServiceProvider);
    final res = await perm.requestNotifications();
    if (res == QavahPermissionOutcome.permanentlyDenied) {
      await perm.openAndroidAppSettings();
    }
    await _refreshPermissions();
  }

  Future<void> _requestExactAlarm() async {
    final perm = ref.read(permissionServiceProvider);
    final allowed = await perm.isExactAlarmAllowed();
    if (!allowed) {
      await perm.openExactAlarmSettings();
    }
    await _refreshPermissions();
  }

  Future<void> _requestCalendar() async {
    final perm = ref.read(permissionServiceProvider);
    final res = await perm.requestCalendar();
    if (res == QavahPermissionOutcome.permanentlyDenied) {
      await perm.openAndroidAppSettings();
    }
    await _refreshPermissions();
  }

  Future<void> _requestContacts() async {
    final perm = ref.read(permissionServiceProvider);
    final res = await perm.requestContacts();
    if (res == QavahPermissionOutcome.permanentlyDenied) {
      await perm.openAndroidAppSettings();
    }
    await _refreshPermissions();
  }

  Future<void> _allowRecommendedAndContinue() async {
    setState(() => _requestingAll = true);
    try {
      final perm = ref.read(permissionServiceProvider);
      if (!_notifGranted) {
        await perm.requestNotifications();
      }
      if (!_calendarGranted) {
        await perm.requestCalendar();
      }
      if (!_contactsGranted) {
        await perm.requestContacts();
      }
      await _refreshPermissions();
    } finally {
      if (mounted) {
        setState(() => _requestingAll = false);
      }
    }
    widget.onCompleted();
  }

  void _nextPage() {
    if (_page < 2) {
      unawaited(
        _pageController.nextPage(
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOutCubic,
        ),
      );
    } else {
      widget.onCompleted();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);

    return Material(
      key: const Key('qavah_welcome_walkthrough'),
      color: colors.background,
      child: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: QavahSpacing.maxMobileContentWidth,
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    QavahSpacing.pageMargin,
                    QavahSpacing.gutterMd,
                    QavahSpacing.pageMargin,
                    QavahSpacing.gutterXs,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const QavahLogoMark(
                            size: 28,
                            iconSize: 16,
                            borderRadius: 8,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            'QAVAH',
                            style: QavahTypography.labelSm.copyWith(
                              color: colors.onSurface,
                              letterSpacing: 3.0,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      TextButton(
                        key: const Key('welcome_skip_button'),
                        onPressed: widget.onCompleted,
                        child: Text(
                          'Skip',
                          style: QavahTypography.labelSm.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: PageView(
                    controller: _pageController,
                    onPageChanged: (idx) => setState(() => _page = idx),
                    children: [
                      const _MeaningSlide(),
                      const _WhatAppDoesSlide(),
                      _PermissionsSlide(
                        notifGranted: _notifGranted,
                        exactAlarmGranted: _exactAlarmGranted,
                        calendarGranted: _calendarGranted,
                        contactsGranted: _contactsGranted,
                        onRequestNotif: () => unawaited(_requestNotification()),
                        onRequestAlarm: () => unawaited(_requestExactAlarm()),
                        onRequestCalendar: () => unawaited(_requestCalendar()),
                        onRequestContacts: () => unawaited(_requestContacts()),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    QavahSpacing.pageMargin,
                    QavahSpacing.gutterSm,
                    QavahSpacing.pageMargin,
                    QavahSpacing.gutterLg,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          for (var i = 0; i < 3; i++) ...[
                            AnimatedContainer(
                              duration: QavahMotion.stateChange,
                              width: i == _page ? 24 : 7,
                              height: 7,
                              decoration: BoxDecoration(
                                color: i == _page
                                    ? colors.onSurface
                                    : colors.outlineVariant,
                                borderRadius: BorderRadius.circular(
                                  QavahRadii.full,
                                ),
                              ),
                            ),
                            if (i < 2) const SizedBox(width: 6),
                          ],
                        ],
                      ),
                      const SizedBox(height: QavahSpacing.gutterMd),
                      if (_page < 2)
                        QavahPillButton(
                          key: const Key('welcome_next_button'),
                          label: _page == 0
                              ? 'How Qavah works'
                              : 'Set up permissions',
                          icon: Icons.arrow_forward,
                          expanded: true,
                          onPressed: _nextPage,
                        )
                      else ...[
                        QavahPillButton(
                          key: const Key('welcome_allow_continue_button'),
                          label: _requestingAll
                              ? 'Requesting permissions…'
                              : 'Allow permissions & begin',
                          icon: Icons.check,
                          expanded: true,
                          onPressed: _requestingAll
                              ? null
                              : () => unawaited(_allowRecommendedAndContinue()),
                        ),
                        const SizedBox(height: QavahSpacing.gutterXs),
                        TextButton(
                          key: const Key('welcome_continue_without_button'),
                          onPressed: widget.onCompleted,
                          child: Text(
                            'Continue without all permissions',
                            style: QavahTypography.labelSm.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ],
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

class _MeaningSlide extends StatelessWidget {
  const _MeaningSlide();

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        horizontal: QavahSpacing.pageMargin,
        vertical: QavahSpacing.gutterMd,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          QavahCard(
            padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
            child: Column(
              children: [
                SizedBox(
                  height: 120,
                  width: double.infinity,
                  child: CustomPaint(
                    painter: _QavahCordGraphicPainter(
                      inkColor: colors.onSurface,
                      mutedColor: colors.outlineVariant,
                    ),
                  ),
                ),
                const SizedBox(height: QavahSpacing.gutterMd),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(QavahRadii.full),
                    border: Border.all(color: colors.outlineVariant),
                  ),
                  child: Text(
                    'HEBREW · קָוָה (QĀVĀH) · STRONG’S H6960',
                    style: QavahTypography.labelSm.copyWith(
                      color: colors.onSurfaceVariant,
                      letterSpacing: 1.0,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterLg),
          Text(
            'What Qavah means',
            style: QavahTypography.displayLgMobile.copyWith(
              color: colors.onSurface,
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterSm),
          Text(
            'In biblical Hebrew, qāvāh (קָוָה) means to wait expectantly, to bind together like braided strands of a strong cord, and to anchor your hope in God.',
            style: QavahTypography.bodyMd.copyWith(
              color: colors.onSurfaceVariant,
              height: 1.55,
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterLg),
          QavahCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '“But they that wait upon the LORD shall renew their strength; they shall mount up with wings as eagles; they shall run, and not be weary; and they shall walk, and not faint.”',
                  style: QavahTypography.scriptureMd.copyWith(
                    color: colors.onSurface,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: QavahSpacing.gutterSm),
                Text(
                  'ISAIAH 40:31 · KJV',
                  style: QavahTypography.labelSm.copyWith(
                    color: colors.onSurfaceVariant,
                    letterSpacing: 0.9,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QavahCordGraphicPainter extends CustomPainter {
  const _QavahCordGraphicPainter({
    required this.inkColor,
    required this.mutedColor,
  });

  final Color inkColor;
  final Color mutedColor;

  @override
  void paint(Canvas canvas, Size size) {
    final cy = size.height * 0.5;
    final left = size.width * 0.08;
    final right = size.width * 0.92;
    final span = right - left;

    // Three braided sine strands symbolizing "qāvāh" (binding together / waiting)
    for (var strand = 0; strand < 3; strand++) {
      final paint = Paint()
        ..color = strand == 1 ? inkColor : mutedColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strand == 1 ? 2.6 : 1.6
        ..strokeCap = StrokeCap.round;

      final path = Path();
      final phase = strand * (math.pi * 2 / 3);
      for (var i = 0; i <= 80; i++) {
        final t = i / 80.0;
        final x = left + span * t;
        final envelope = math.sin(t * math.pi);
        final y = cy + math.sin(t * math.pi * 4 + phase) * 20 * envelope;
        if (i == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      canvas.drawPath(path, paint);
    }

    // Center quiet compass circle anchoring the braided strands
    final ringFill = Paint()..color = inkColor;
    final ringStroke = Paint()
      ..color = inkColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;
    canvas.drawCircle(Offset(size.width * 0.5, cy), 18, ringStroke);
    canvas.drawCircle(Offset(size.width * 0.5, cy), 4.5, ringFill);
  }

  @override
  bool shouldRepaint(covariant _QavahCordGraphicPainter oldDelegate) =>
      oldDelegate.inkColor != inkColor || oldDelegate.mutedColor != mutedColor;
}

class _WhatAppDoesSlide extends StatelessWidget {
  const _WhatAppDoesSlide();

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    const pillars = [
      (
        icon: Icons.menu_book_outlined,
        title: 'Offline KJV & Strong’s',
        body: 'Read all 66 books of KJV 1769 offline, search fast, and explore Hebrew & Greek word studies.',
      ),
      (
        icon: Icons.alarm_outlined,
        title: 'Prayer & Fasting Rhythm',
        body: 'Schedule daily prayer watches, guided fasts, exact reminders, and your Android home-screen widget.',
      ),
      (
        icon: Icons.lock_outline,
        title: 'Private Journal & Mood',
        body: 'Reflections stay device-local by default with optional biometric lock, plus Mood & Word Scripture pairings.',
      ),
      (
        icon: Icons.groups_outlined,
        title: 'Quiet Prayer Circles',
        body: 'Pray together with trusted friends via private invite circles or post anonymously in communities.',
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        horizontal: QavahSpacing.pageMargin,
        vertical: QavahSpacing.gutterMd,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'A quiet spiritual rhythm',
            style: QavahTypography.displayLgMobile.copyWith(
              color: colors.onSurface,
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterXs),
          Text(
            'Zero ads, zero noise, offline-first Scripture, and complete ownership of your spiritual records.',
            style: QavahTypography.bodyMd.copyWith(
              color: colors.onSurfaceVariant,
              height: 1.45,
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterLg),
          for (final item in pillars) ...[
            QavahCard(
              padding: const EdgeInsets.all(QavahSpacing.gutterMd),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: colors.surfaceContainerHigh,
                      shape: BoxShape.circle,
                      border: Border.all(color: colors.outlineVariant),
                    ),
                    child: Icon(item.icon, size: 20, color: colors.onSurface),
                  ),
                  const SizedBox(width: QavahSpacing.gutterMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          style: QavahTypography.titleMd.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          item.body,
                          style: QavahTypography.bodyMd.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: QavahSpacing.gutterSm),
          ],
        ],
      ),
    );
  }
}

class _PermissionsSlide extends StatelessWidget {
  const _PermissionsSlide({
    required this.notifGranted,
    required this.exactAlarmGranted,
    required this.calendarGranted,
    required this.contactsGranted,
    required this.onRequestNotif,
    required this.onRequestAlarm,
    required this.onRequestCalendar,
    required this.onRequestContacts,
  });

  final bool notifGranted;
  final bool exactAlarmGranted;
  final bool calendarGranted;
  final bool contactsGranted;
  final VoidCallback onRequestNotif;
  final VoidCallback onRequestAlarm;
  final VoidCallback onRequestCalendar;
  final VoidCallback onRequestContacts;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        horizontal: QavahSpacing.pageMargin,
        vertical: QavahSpacing.gutterMd,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Permissions setup',
            style: QavahTypography.displayLgMobile.copyWith(
              color: colors.onSurface,
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterXs),
          Text(
            'Choose what Qavah can connect with on your Android device. Every permission is optional and changeable anytime in Settings.',
            style: QavahTypography.bodyMd.copyWith(
              color: colors.onSurfaceVariant,
              height: 1.45,
            ),
          ),
          const SizedBox(height: QavahSpacing.gutterLg),
          _PermissionTile(
            key: const Key('perm_tile_notifications'),
            icon: Icons.notifications_outlined,
            title: 'Notifications',
            description:
                'Calm chimes for daily prayer watches and fasting check-ins.',
            granted: notifGranted,
            onAllow: onRequestNotif,
          ),
          const SizedBox(height: QavahSpacing.gutterSm),
          _PermissionTile(
            key: const Key('perm_tile_alarms'),
            icon: Icons.alarm_outlined,
            title: 'Exact alarms',
            description: 'Ensures your scheduled prayer reminders ring on the exact minute.',
            granted: exactAlarmGranted,
            onAllow: onRequestAlarm,
          ),
          const SizedBox(height: QavahSpacing.gutterSm),
          _PermissionTile(
            key: const Key('perm_tile_calendar'),
            icon: Icons.calendar_today_outlined,
            title: 'Calendar access',
            description: 'Sync prayer schedules and fasting plans with your device calendar.',
            granted: calendarGranted,
            onAllow: onRequestCalendar,
          ),
          const SizedBox(height: QavahSpacing.gutterSm),
          _PermissionTile(
            key: const Key('perm_tile_contacts'),
            icon: Icons.contacts_outlined,
            title: 'Contacts access',
            description: 'Helps you invite trusted friends to Private Prayer Circles. Contacts stay strictly on-device.',
            granted: contactsGranted,
            onAllow: onRequestContacts,
          ),
        ],
      ),
    );
  }
}

class _PermissionTile extends StatelessWidget {
  const _PermissionTile({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.granted,
    required this.onAllow,
  });

  final IconData icon;
  final String title;
  final String description;
  final bool granted;
  final VoidCallback onAllow;

  @override
  Widget build(BuildContext context) {
    final colors = QavahColors.of(context);
    return QavahCard(
      padding: const EdgeInsets.all(QavahSpacing.gutterMd),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: colors.surfaceContainerHigh,
              shape: BoxShape.circle,
              border: Border.all(color: colors.outlineVariant),
            ),
            child: Icon(icon, size: 20, color: colors.onSurface),
          ),
          const SizedBox(width: QavahSpacing.gutterMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: QavahTypography.titleMd.copyWith(
                    color: colors.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: QavahTypography.bodyMd.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: QavahSpacing.gutterSm),
          QavahPillButton(
            label: granted ? 'Allowed' : 'Allow',
            icon: granted ? Icons.check : null,
            variant: granted
                ? QavahPillButtonVariant.secondary
                : QavahPillButtonVariant.primary,
            compact: true,
            onPressed: granted ? null : onAllow,
          ),
        ],
      ),
    );
  }
}
