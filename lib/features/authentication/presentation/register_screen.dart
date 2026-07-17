import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/all_in_logo.dart';
import '../../../core/widgets/app_background.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../data/authentication_api.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _name = TextEditingController();
  final _cpf = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _authenticationApi = const AuthenticationApi();
  bool _loading = false;

  @override
  void dispose() {
    _name.dispose();
    _cpf.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    setState(() => _loading = true);

    try {
      await _authenticationApi.registerMember(
        cpf: _cpf.text.trim(),
        name: _name.text.trim(),
        email: _email.text.trim(),
        password: _password.text,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Cadastro criado. Agora você já pode entrar.')),
      );
      context.go('/login');
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.toString())),
      );
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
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
                        size: 58, alignment: MainAxisAlignment.center),
                  ),
                  const SizedBox(height: 30),
                  AppCard(
                    padding: const EdgeInsets.all(22),
                    highlight: true,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('CRIAR CADASTRO',
                            style: AppTextStyles.displayLarge),
                        const SizedBox(height: 8),
                        Text(
                          'Informe seus dados para criar seu acesso ao Ministério All In.',
                          style: AppTextStyles.bodyMedium.copyWith(height: 1.4),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  TextField(
                    controller: _name,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.badge_outlined),
                      labelText: 'Nome completo',
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _cpf,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.person_search_outlined),
                      labelText: 'CPF',
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.alternate_email),
                      labelText: 'E-mail',
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _password,
                    obscureText: true,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.password),
                      labelText: 'Senha',
                    ),
                  ),
                  const SizedBox(height: 18),
                  AppPrimaryButton(
                    label: _loading ? 'Criando...' : 'Criar cadastro',
                    icon: Icons.person_add_alt_1,
                    onPressed: _loading ? null : _register,
                  ),
                  const SizedBox(height: 12),
                  AppSecondaryButton(
                    label: 'Voltar para login',
                    icon: Icons.arrow_back,
                    onPressed: _loading ? null : () => context.go('/login'),
                  ),
                  const SizedBox(height: 18),
                  AppCard(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        const Icon(Icons.info_outline,
                            color: AppColors.gold, size: 18),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Este cadastro cria um usuário no Keycloak e um membro na base da igreja.',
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
