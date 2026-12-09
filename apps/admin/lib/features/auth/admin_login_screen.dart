import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/admin_providers.dart';
import '../../core/firebase/admin_firebase.dart';
import '../../core/theme/admin_theme.dart';
import '../../core/widgets/qavah_admin_logo_mark.dart';

class AdminLoginScreen extends ConsumerStatefulWidget {
  const AdminLoginScreen({super.key});

  @override
  ConsumerState<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends ConsumerState<AdminLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _submitting = false;
  String? _error;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submitEmail() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      final session = await ref
          .read(adminAuthServiceProvider)
          .signInWithEmailAndPassword(
            email: _emailController.text.trim(),
            password: _passwordController.text,
          );
      if (mounted && !session.isAuthorized && session.message != null) {
        setState(() => _error = session.message);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _error = 'Sign-in failed: $e');
      }
    } finally {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  Future<void> _submitGoogle() async {
    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      final session = await ref
          .read(adminAuthServiceProvider)
          .signInWithGoogle();
      if (mounted && !session.isAuthorized && session.message != null) {
        setState(() => _error = session.message);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _error = 'Google sign-in failed: $e');
      }
    } finally {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final session = ref.watch(currentAdminSessionProvider);
    final bannerMessage = _error ?? session.message;

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: AdminPanelCard(
              padding: const EdgeInsets.all(28),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const QavahAdminLogoMark(
                              size: 44,
                              iconSize: 24,
                              borderRadius: 12,
                            ),
                            const SizedBox(width: 12),
                            Text('Qavah', style: theme.textTheme.displaySmall),
                          ],
                        ),
                        const AdminMonochromeBadge(
                          label: AdminFirebaseBootstrap.useEmulator
                              ? 'EMULATOR'
                              : AdminFirebaseBootstrap.environmentName,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Administrative Web Panel',
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Authorized personnel only. Access requires a server-verified Firebase Auth custom claim (admin or moderator).',
                      style: theme.textTheme.bodySmall,
                    ),
                    const SizedBox(height: 22),
                    if (bannerMessage != null && bannerMessage.isNotEmpty) ...[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: theme.colorScheme.outline),
                        ),
                        child: Text(
                          bannerMessage,
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                    TextFormField(
                      key: const Key('admin_login_email'),
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      autofillHints: const [AutofillHints.email],
                      decoration: const InputDecoration(
                        labelText: 'Admin Email',
                        hintText: 'admin@qavah.app',
                      ),
                      validator: (v) {
                        if (v == null || !v.contains('@')) {
                          return 'Enter a valid email address.';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      key: const Key('admin_login_password'),
                      controller: _passwordController,
                      obscureText: true,
                      autofillHints: const [AutofillHints.password],
                      decoration: const InputDecoration(labelText: 'Password'),
                      validator: (v) {
                        if (v == null || v.length < 6) {
                          return 'Enter your password.';
                        }
                        return null;
                      },
                      onFieldSubmitted: (_) => _submitEmail(),
                    ),
                    const SizedBox(height: 20),
                    FilledButton(
                      key: const Key('admin_login_submit'),
                      onPressed: _submitting ? null : _submitEmail,
                      child: Text(
                        _submitting ? 'Verifying claim...' : 'Sign in',
                      ),
                    ),
                    const SizedBox(height: 10),
                    OutlinedButton.icon(
                      key: const Key('admin_login_google'),
                      onPressed: _submitting ? null : _submitGoogle,
                      icon: const Icon(Icons.account_circle_outlined, size: 18),
                      label: const Text('Continue with Google'),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Privacy invariant: Admin accounts cannot read private user journals, mood check-ins, or personal prayers.',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
