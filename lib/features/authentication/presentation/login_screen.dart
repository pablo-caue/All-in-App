import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/api/api_client.dart';
import '../../../core/widgets/all_in_logo.dart';
import '../../../core/widgets/app_background.dart';
import '../../../core/widgets/app_button.dart';
import '../../../shared/providers/app_providers.dart';
import '../data/authentication_api.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _username = TextEditingController();
  final _password = TextEditingController();
  final _authenticationApi = const AuthenticationApi();
  final _focusNode = FocusNode();
  int _step = 0;
  bool _loading = false;

  @override
  void dispose() {
    _username.dispose();
    _password.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _next() {
    if (_step == 1 && _username.text.trim().isEmpty) {
      _showMessage('Informe seu CPF ou e-mail.');
      return;
    }

    if (_step < 2) {
      setState(() => _step += 1);
      Future<void>.delayed(const Duration(milliseconds: 260), () {
        if (mounted) _focusNode.requestFocus();
      });
      return;
    }

    _login();
  }

  void _back() {
    if (_loading) return;
    if (_step == 0) {
      context.go('/onboarding');
      return;
    }
    setState(() => _step -= 1);
  }

  Future<void> _login() async {
    if (_password.text.isEmpty) {
      _showMessage('Informe sua senha.');
      return;
    }

    setState(() => _loading = true);

    try {
      final user = await _authenticationApi.login(
        username: _username.text,
        password: _password.text,
      );

      if (!mounted) return;
      ref.read(currentUserProvider.notifier).setUser(user);
      context.go('/home');
    } on ApiException catch (error) {
      if (!mounted) return;
      _showMessage(error.message);
    } catch (error, stackTrace) {
      debugPrint('Erro inesperado no login: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (!mounted) return;
      _showMessage('Não foi possível fazer login.');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 430),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: IconButton(
                        onPressed: _back,
                        icon: const Icon(Icons.arrow_back_ios_new),
                      ),
                    ),
                    const Spacer(),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 360),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeInCubic,
                      transitionBuilder: (child, animation) {
                        final offset = Tween<Offset>(
                          begin: const Offset(0.08, 0),
                          end: Offset.zero,
                        ).animate(animation);
                        return FadeTransition(
                          opacity: animation,
                          child: SlideTransition(position: offset, child: child),
                        );
                      },
                      child: _StepContent(
                        key: ValueKey(_step),
                        step: _step,
                        username: _username,
                        password: _password,
                        focusNode: _focusNode,
                        loading: _loading,
                        onSubmit: _next,
                      ),
                    ),
                    const SizedBox(height: 34),
                    _ProgressDots(step: _step),
                    const SizedBox(height: 22),
                    AppPrimaryButton(
                      label: _loading
                          ? 'Entrando...'
                          : _step == 0
                              ? 'Começar'
                              : _step == 1
                                  ? 'Continuar'
                                  : 'Entrar',
                      icon: _step == 2 ? Icons.login : Icons.arrow_forward,
                      onPressed: _loading ? null : _next,
                    ),
                    const SizedBox(height: 14),
                    TextButton(
                      onPressed: _loading ? null : () => context.go('/register'),
                      child: const Text('Criar cadastro de membro'),
                    ),
                    const Spacer(),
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

class _StepContent extends StatelessWidget {
  const _StepContent({
    super.key,
    required this.step,
    required this.username,
    required this.password,
    required this.focusNode,
    required this.loading,
    required this.onSubmit,
  });

  final int step;
  final TextEditingController username;
  final TextEditingController password;
  final FocusNode focusNode;
  final bool loading;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    if (step == 0) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AllInLogo(size: 64),
          const SizedBox(height: 34),
          Text('Sua igreja,\nsem ruído.', style: AppTextStyles.displayLarge.copyWith(fontSize: 40, height: 1.05)),
          const SizedBox(height: 14),
          Text(
            'Entre para acompanhar avisos, cultos, ministérios e sua jornada na comunidade.',
            style: AppTextStyles.bodyLarge.copyWith(height: 1.45),
          ),
        ],
      );
    }

    if (step == 1) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Quem está entrando?', style: AppTextStyles.displayLarge),
          const SizedBox(height: 10),
          Text('Use o CPF cadastrado ou seu e-mail.', style: AppTextStyles.bodyMedium),
          const SizedBox(height: 28),
          TextField(
            controller: username,
            focusNode: focusNode,
            enabled: !loading,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            onSubmitted: (_) => onSubmit(),
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.person_outline),
              labelText: 'CPF ou e-mail',
            ),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Agora sua senha.', style: AppTextStyles.displayLarge),
        const SizedBox(height: 10),
        Text('Acesso protegido pelo Keycloak.', style: AppTextStyles.bodyMedium),
        const SizedBox(height: 28),
        TextField(
          controller: password,
          focusNode: focusNode,
          enabled: !loading,
          obscureText: true,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => onSubmit(),
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.lock_outline),
            labelText: 'Senha',
          ),
        ),
        const SizedBox(height: 10),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton(
            onPressed: loading ? null : () {},
            child: const Text('Esqueci minha senha'),
          ),
        ),
      ],
    );
  }
}

class _ProgressDots extends StatelessWidget {
  const _ProgressDots({required this.step});

  final int step;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var index = 0; index < 3; index++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            width: index == step ? 28 : 8,
            height: 8,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: index == step ? AppColors.gold : AppColors.border,
              borderRadius: BorderRadius.circular(99),
            ),
          ),
      ],
    );
  }
}
