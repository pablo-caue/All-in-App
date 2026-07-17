import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/config/app_config.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/all_in_logo.dart';
import '../../../core/widgets/app_background.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController(text: AppConfig.demoEmail);
  final _password = TextEditingController(text: AppConfig.demoPassword);
  bool _remember = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _login() {
    if (_email.text == AppConfig.demoEmail &&
        _password.text == AppConfig.demoPassword) {
      context.go('/home');
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Use as credenciais de demonstração.')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.lg),
                children: [
                  const SizedBox(height: 20),
                  const Center(
                      child: AllInLogo(
                          size: 58, alignment: MainAxisAlignment.center)),
                  const SizedBox(height: 30),
                  AppCard(
                    padding: const EdgeInsets.all(22),
                    highlight: true,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('ENTRAR NA NAVE',
                            style: AppTextStyles.displayLarge),
                        const SizedBox(height: 8),
                        Text(
                          'Acesse a demonstração da plataforma digital do Ministério All In.',
                          style: AppTextStyles.bodyMedium.copyWith(height: 1.4),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            const Icon(Icons.lock_outline,
                                color: AppColors.gold, size: 18),
                            const SizedBox(width: 8),
                            Text('Ambiente de demonstração',
                                style: AppTextStyles.label
                                    .copyWith(color: AppColors.goldLight)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  TextField(
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.alternate_email),
                        labelText: 'E-mail'),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _password,
                    obscureText: true,
                    decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.password), labelText: 'Senha'),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Checkbox(
                          value: _remember,
                          activeColor: AppColors.gold,
                          onChanged: (value) =>
                              setState(() => _remember = value ?? true)),
                      const Text('Lembrar de mim'),
                      const Spacer(),
                      TextButton(
                          onPressed: () {},
                          child: const Text('Esqueci minha senha')),
                    ],
                  ),
                  const SizedBox(height: 18),
                  AppPrimaryButton(
                      label: 'Entrar', icon: Icons.login, onPressed: _login),
                  const SizedBox(height: 12),
                  AppSecondaryButton(
                      label: 'Entrar como visitante',
                      icon: Icons.person_outline,
                      onPressed: () => context.go('/home')),
                  const SizedBox(height: 18),
                  AppCard(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        const Icon(Icons.key, color: AppColors.gold, size: 18),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Demo: ${AppConfig.demoEmail} / ${AppConfig.demoPassword}',
                            style: AppTextStyles.label
                                .copyWith(color: AppColors.whiteSecondary),
                          ),
                        ),
                      ],
                    ),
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
