import 'package:material_ui/material_ui.dart';
import 'package:qavah_mobile/core/firebase/firebase_bootstrap.dart';
import 'package:qavah_mobile/features/auth/data/auth_repository.dart';
import 'package:qavah_mobile/features/auth/domain/auth_user.dart';
import 'package:qavah_mobile/widgets/qavah_logo_mark.dart';

/// Phase 2 monochrome authentication verification gate.
///
/// Follows the `login/code.html` monochrome layout to verify real Firebase
/// Authentication (Email/Password, Google Sign-In, Password Reset, Session
/// Persistence, and `users/{uid}` Firestore profile connectivity) prior to
/// building full application screens in Phases 3–4.
class Phase2AuthGate extends StatelessWidget {
  const Phase2AuthGate({
    super.key,
    required this.bootstrapResult,
    required this.authRepository,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final FirebaseBootstrapResult bootstrapResult;
  final AuthRepository? authRepository;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    if (!bootstrapResult.isConfigured || authRepository == null) {
      return _FirebaseUnconfiguredView(
        bootstrapResult: bootstrapResult,
        isDarkMode: isDarkMode,
        onToggleTheme: onToggleTheme,
      );
    }

    return StreamBuilder<QavahAuthUser?>(
      stream: authRepository!.authStateChanges(),
      initialData: authRepository!.currentUser,
      builder: (context, snapshot) {
        final user = snapshot.data;
        if (user == null) {
          return _Phase2AuthFormScreen(
            authRepository: authRepository!,
            bootstrapResult: bootstrapResult,
            isDarkMode: isDarkMode,
            onToggleTheme: onToggleTheme,
          );
        }
        return _Phase2SignedInScreen(
          user: user,
          authRepository: authRepository!,
          bootstrapResult: bootstrapResult,
          isDarkMode: isDarkMode,
          onToggleTheme: onToggleTheme,
        );
      },
    );
  }
}

class _Phase2AuthFormScreen extends StatefulWidget {
  const _Phase2AuthFormScreen({
    required this.authRepository,
    required this.bootstrapResult,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final AuthRepository authRepository;
  final FirebaseBootstrapResult bootstrapResult;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  @override
  State<_Phase2AuthFormScreen> createState() => _Phase2AuthFormScreenState();
}

class _Phase2AuthFormScreenState extends State<_Phase2AuthFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isRegisterMode = false;
  bool _obscurePassword = true;
  bool _busy = false;
  String? _statusMessage;
  bool _isError = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submitEmailAuth() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    setState(() {
      _busy = true;
      _statusMessage = null;
      _isError = false;
    });

    try {
      if (_isRegisterMode) {
        await widget.authRepository.registerWithEmail(
          email: _emailController.text,
          password: _passwordController.text,
          displayName: _nameController.text,
        );
      } else {
        await widget.authRepository.signInWithEmail(
          email: _emailController.text,
          password: _passwordController.text,
        );
      }
    } on AuthFailure catch (e) {
      if (mounted) {
        setState(() {
          _statusMessage = e.message;
          _isError = true;
        });
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _submitGoogleSignIn() async {
    setState(() {
      _busy = true;
      _statusMessage = null;
      _isError = false;
    });

    try {
      await widget.authRepository.signInWithGoogle();
    } on AuthFailure catch (e) {
      if (mounted) {
        setState(() {
          _statusMessage = e.message;
          _isError = true;
        });
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _resetPassword() async {
    final email = _emailController.text.trim();
    if (email.isEmpty || !email.contains('@')) {
      setState(() {
        _statusMessage = 'Enter your email address first to send a reset link.';
        _isError = true;
      });
      return;
    }

    setState(() {
      _busy = true;
      _statusMessage = null;
      _isError = false;
    });

    try {
      await widget.authRepository.sendPasswordResetEmail(email);
      if (mounted) {
        setState(() {
          _statusMessage = 'Password reset email sent to $email.';
          _isError = false;
        });
      }
    } on AuthFailure catch (e) {
      if (mounted) {
        setState(() {
          _statusMessage = e.message;
          _isError = true;
        });
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 390),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: colors.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(color: colors.outlineVariant),
                          ),
                          child: Text(
                            widget.bootstrapResult.usingEmulators
                                ? '${widget.bootstrapResult.environment.key} · emulator'
                                : widget.bootstrapResult.environment.key,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        key: const Key('theme_toggle_button'),
                        tooltip: widget.isDarkMode
                            ? 'Switch to light mode'
                            : 'Switch to dark mode',
                        onPressed: widget.onToggleTheme,
                        style: IconButton.styleFrom(
                          backgroundColor: colors.surfaceContainerLow,
                          foregroundColor: colors.onSurface,
                          side: BorderSide(color: colors.outlineVariant),
                        ),
                        icon: Icon(
                          widget.isDarkMode
                              ? Icons.light_mode_outlined
                              : Icons.dark_mode_outlined,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  Column(
                    children: [
                      const QavahLogoMark(),
                      const SizedBox(height: 14),
                      Text(
                        'Qavah',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.6,
                          color: colors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _isRegisterMode
                            ? 'Create an account to sync your prayers, fasts, and notes.'
                            : 'Sign in to sync your prayers, fasts, and notes.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  if (_statusMessage != null) ...[
                    Container(
                      key: const Key('auth_status_banner'),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _isError
                              ? colors.onSurface
                              : colors.outlineVariant,
                        ),
                      ),
                      child: Text(
                        _statusMessage!,
                        style: TextStyle(fontSize: 13, color: colors.onSurface),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                  Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (_isRegisterMode) ...[
                          TextFormField(
                            key: const Key('auth_name_field'),
                            controller: _nameController,
                            enabled: !_busy,
                            textInputAction: TextInputAction.next,
                            decoration: _inputDecoration(
                              colors,
                              label: 'Full name',
                              hint: 'Your name',
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter your name.';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 14),
                        ],
                        TextFormField(
                          key: const Key('auth_email_field'),
                          controller: _emailController,
                          enabled: !_busy,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          decoration: _inputDecoration(
                            colors,
                            label: 'Email address',
                            hint: 'you@example.com',
                          ),
                          validator: (value) {
                            final trimmed = value?.trim() ?? '';
                            if (trimmed.isEmpty || !trimmed.contains('@')) {
                              return 'Enter a valid email address.';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          key: const Key('auth_password_field'),
                          controller: _passwordController,
                          enabled: !_busy,
                          obscureText: _obscurePassword,
                          textInputAction: TextInputAction.done,
                          onFieldSubmitted: (_) => _submitEmailAuth(),
                          decoration: _inputDecoration(
                            colors,
                            label: 'Password',
                            hint: 'At least 6 characters',
                            suffixIcon: IconButton(
                              tooltip: _obscurePassword
                                  ? 'Show password'
                                  : 'Hide password',
                              onPressed: () => setState(
                                () => _obscurePassword = !_obscurePassword,
                              ),
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                size: 20,
                              ),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.length < 6) {
                              return 'Password must be at least 6 characters.';
                            }
                            return null;
                          },
                        ),
                        if (!_isRegisterMode)
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              key: const Key('auth_forgot_password_button'),
                              onPressed: _busy ? null : _resetPassword,
                              child: Text(
                                'Forgot password?',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: colors.onSurface,
                                ),
                              ),
                            ),
                          )
                        else
                          const SizedBox(height: 16),
                        FilledButton(
                          key: const Key('auth_submit_button'),
                          onPressed: _busy ? null : _submitEmailAuth,
                          style: FilledButton.styleFrom(
                            backgroundColor: colors.primary,
                            foregroundColor: colors.onPrimary,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: const StadiumBorder(),
                          ),
                          child: _busy
                              ? SizedBox(
                                  height: 18,
                                  width: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: colors.onPrimary,
                                  ),
                                )
                              : Text(
                                  _isRegisterMode
                                      ? 'Create account'
                                      : 'Sign in',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(child: Divider(color: colors.outlineVariant)),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          'or',
                          style: TextStyle(
                            fontSize: 12,
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ),
                      Expanded(child: Divider(color: colors.outlineVariant)),
                    ],
                  ),
                  const SizedBox(height: 18),
                  OutlinedButton.icon(
                    key: const Key('auth_google_button'),
                    onPressed: _busy ? null : _submitGoogleSignIn,
                    style: OutlinedButton.styleFrom(
                      backgroundColor: colors.surfaceContainerLow,
                      foregroundColor: colors.onSurface,
                      side: BorderSide(color: colors.outlineVariant),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: const StadiumBorder(),
                    ),
                    icon: const Icon(Icons.account_circle_outlined, size: 20),
                    label: const Text(
                      'Continue with Google',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 4,
                    runSpacing: 4,
                    children: [
                      Text(
                        _isRegisterMode
                            ? 'Already have an account?'
                            : 'New to Qavah?',
                        style: TextStyle(
                          fontSize: 14,
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      GestureDetector(
                        key: const Key('auth_mode_toggle'),
                        onTap: _busy
                            ? null
                            : () => setState(() {
                                _isRegisterMode = !_isRegisterMode;
                                _statusMessage = null;
                              }),
                        child: Text(
                          _isRegisterMode ? 'Sign in' : 'Create account',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: colors.onSurface,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(
    ColorScheme colors, {
    required String label,
    required String hint,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      filled: true,
      fillColor: colors.surfaceContainerLow,
      suffixIcon: suffixIcon,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: colors.outlineVariant),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: colors.outlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: colors.primary, width: 1.5),
      ),
    );
  }
}

class _Phase2SignedInScreen extends StatefulWidget {
  const _Phase2SignedInScreen({
    required this.user,
    required this.authRepository,
    required this.bootstrapResult,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final QavahAuthUser user;
  final AuthRepository authRepository;
  final FirebaseBootstrapResult bootstrapResult;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  @override
  State<_Phase2SignedInScreen> createState() => _Phase2SignedInScreenState();
}

class _Phase2SignedInScreenState extends State<_Phase2SignedInScreen> {
  String? _diagnosticMessage;
  bool _busy = false;

  Future<void> _verifyFirestoreProfile() async {
    setState(() {
      _busy = true;
      _diagnosticMessage = null;
    });
    try {
      final profile = await widget.authRepository.verifyUserProfileRead();
      if (mounted) {
        setState(() {
          _diagnosticMessage = profile == null
              ? 'No profile document found at users/${widget.user.uid}.'
              : 'Firestore read verified: users/${widget.user.uid} (schema v${profile['schemaVersion'] ?? 1}).';
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _diagnosticMessage = 'Firestore read check failed: $e';
        });
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 390),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Row(
                        children: [
                          QavahLogoMark(
                            size: 36,
                            iconSize: 20,
                            borderRadius: 10,
                          ),
                          SizedBox(width: 10),
                          Text(
                            'Qavah',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.3,
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        key: const Key('theme_toggle_button'),
                        onPressed: widget.onToggleTheme,
                        style: IconButton.styleFrom(
                          backgroundColor: colors.surfaceContainerLow,
                          foregroundColor: colors.onSurface,
                          side: BorderSide(color: colors.outlineVariant),
                        ),
                        icon: Icon(
                          widget.isDarkMode
                              ? Icons.light_mode_outlined
                              : Icons.dark_mode_outlined,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: colors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: colors.outlineVariant),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Signed in — Phase 2 verified',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: colors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Name: ${widget.user.displayName?.isNotEmpty == true ? widget.user.displayName : 'Not set'}',
                          style: TextStyle(
                            fontSize: 14,
                            color: colors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Email: ${widget.user.email ?? 'Unavailable'}',
                          style: TextStyle(
                            fontSize: 14,
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'UID: ${widget.user.uid}',
                          style: TextStyle(
                            fontSize: 12,
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Email verified: ${widget.user.emailVerified ? 'Yes' : 'Pending'} · '
                          'App Check: ${widget.bootstrapResult.appCheckActivated ? 'Active' : 'Emulator/Monitor'}',
                          style: TextStyle(
                            fontSize: 12,
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (_diagnosticMessage != null) ...[
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: colors.outlineVariant),
                      ),
                      child: Text(
                        _diagnosticMessage!,
                        style: TextStyle(fontSize: 13, color: colors.onSurface),
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  FilledButton(
                    key: const Key('verify_firestore_button'),
                    onPressed: _busy ? null : _verifyFirestoreProfile,
                    style: FilledButton.styleFrom(
                      backgroundColor: colors.primary,
                      foregroundColor: colors.onPrimary,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: const StadiumBorder(),
                    ),
                    child: const Text('Verify Firestore profile read'),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    key: const Key('sign_out_button'),
                    onPressed: _busy ? null : widget.authRepository.signOut,
                    style: OutlinedButton.styleFrom(
                      backgroundColor: colors.surfaceContainerLow,
                      foregroundColor: colors.onSurface,
                      side: BorderSide(color: colors.outlineVariant),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: const StadiumBorder(),
                    ),
                    child: const Text('Sign out'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FirebaseUnconfiguredView extends StatelessWidget {
  const _FirebaseUnconfiguredView({
    required this.bootstrapResult,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final FirebaseBootstrapResult bootstrapResult;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 390),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: IconButton(
                      key: const Key('theme_toggle_button'),
                      onPressed: onToggleTheme,
                      style: IconButton.styleFrom(
                        backgroundColor: colors.surfaceContainerLow,
                        foregroundColor: colors.onSurface,
                        side: BorderSide(color: colors.outlineVariant),
                      ),
                      icon: Icon(
                        isDarkMode
                            ? Icons.light_mode_outlined
                            : Icons.dark_mode_outlined,
                        size: 20,
                      ),
                    ),
                  ),
                  const Spacer(),
                  const Center(child: QavahLogoMark()),
                  const SizedBox(height: 16),
                  Text(
                    'Qavah',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.6,
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: colors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: colors.outlineVariant),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Firebase configuration required',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: colors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Environment: ${bootstrapResult.environment.key}\n'
                          'Connect qavah-${bootstrapResult.environment.key} using '
                          'docs/setup/firebase-setup.md and place your local '
                          'google-services.json before signing in.',
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.5,
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
