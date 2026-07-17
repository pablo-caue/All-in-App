import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/api/api_client.dart';
import '../../../core/formatters/app_formatters.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../shared/mock/mock_data.dart';
import '../../../shared/providers/app_providers.dart';
import '../../authentication/data/authentication_api.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final themeMode = ref.watch(appThemeModeProvider);
    final colors = context.palette;
    final items = [
      _ProfileAction(
        label: 'Notificações',
        icon: Icons.notifications_none,
        onTap: () => context.push('/notifications'),
      ),
      _ProfileAction(
        label: 'Privacidade',
        icon: Icons.privacy_tip_outlined,
        onTap: () => _showComingSoon(context, 'Privacidade'),
      ),
      _ProfileAction(
        label: 'Alterar senha',
        icon: Icons.lock_reset,
        onTap: () => _showChangePasswordDialog(context),
      ),
      _ProfileAction(
        label: 'Ajuda',
        icon: Icons.help_outline,
        onTap: () => _showComingSoon(context, 'Ajuda'),
      ),
      _ProfileAction(
        label: 'Termos',
        icon: Icons.description_outlined,
        onTap: () => _showComingSoon(context, 'Termos'),
      ),
      _ProfileAction(
        label: 'Sair',
        icon: Icons.logout,
        danger: true,
        onTap: () => _confirmLogout(context, ref),
      ),
    ];

    return AppScaffold(
      title: 'Perfil',
      child: ListView(
        children: [
          Row(
            children: [
              AppAvatar(name: user.name, size: 70),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user.name, style: AppTextStyles.headingLarge),
                    Text(user.email, style: AppTextStyles.bodyMedium),
                    Text(roleLabel(user.role), style: AppTextStyles.bodyMedium),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          AppCard(
            highlight: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Sua comunidade', style: AppTextStyles.label),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Ministérios: ${user.ministries.join(', ')}',
                  style: AppTextStyles.bodyLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text('Igreja: Ministério All In',
                    style: AppTextStyles.bodyMedium),
                const SizedBox(height: AppSpacing.xs),
                Text('Telefone: ${user.phone}',
                    style: AppTextStyles.bodyMedium),
              ],
            ),
          ),
          const SizedBox(height: 16),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: colors.gold.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        Icons.contrast_rounded,
                        color: colors.goldDark,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Aparência',
                        style: AppTextStyles.bodyLarge.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<ThemeMode>(
                    segments: const [
                      ButtonSegment(
                        value: ThemeMode.light,
                        icon: Icon(Icons.light_mode_outlined),
                        label: Text('Claro'),
                      ),
                      ButtonSegment(
                        value: ThemeMode.dark,
                        icon: Icon(Icons.dark_mode_outlined),
                        label: Text('Escuro'),
                      ),
                    ],
                    selected: {themeMode},
                    onSelectionChanged: (value) {
                      ref.read(appThemeModeProvider.notifier).state =
                          value.first;
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          for (final item in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: AppCard(
                onTap: item.onTap,
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: (item.danger ? colors.error : colors.gold)
                            .withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        item.icon,
                        color: item.danger ? colors.error : colors.goldDark,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        item.label,
                        style: AppTextStyles.bodyLarge.copyWith(
                          color: item.danger ? colors.error : null,
                        ),
                      ),
                    ),
                    const Icon(Icons.chevron_right),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _confirmLogout(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Sair da conta?'),
          content: const Text(
              'Você precisará informar suas credenciais para entrar novamente.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Sair'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !context.mounted) return;

    await const AuthenticationApi().logout();
    ref.read(currentUserProvider.notifier).setUser(MockData.initialUser);

    if (context.mounted) {
      context.go('/login');
    }
  }

  void _showComingSoon(BuildContext context, String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$title será configurado em breve.')),
    );
  }

  Future<void> _showChangePasswordDialog(BuildContext context) async {
    await showDialog<void>(
      context: context,
      builder: (_) => const _ChangePasswordDialog(),
    );
  }
}

class _ChangePasswordDialog extends StatefulWidget {
  const _ChangePasswordDialog();

  @override
  State<_ChangePasswordDialog> createState() => _ChangePasswordDialogState();
}

class _ChangePasswordDialogState extends State<_ChangePasswordDialog> {
  final _currentPassword = TextEditingController();
  final _password = TextEditingController();
  final _confirmation = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _currentPassword.dispose();
    _password.dispose();
    _confirmation.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_currentPassword.text.isEmpty) {
      _showMessage('Informe a senha atual.');
      return;
    }
    if (_password.text.length < 6) {
      _showMessage('A nova senha precisa ter pelo menos 6 caracteres.');
      return;
    }
    if (_password.text != _confirmation.text) {
      _showMessage('As senhas não conferem.');
      return;
    }

    setState(() => _loading = true);

    try {
      await const AuthenticationApi().changePassword(
        currentPassword: _currentPassword.text,
        password: _password.text,
      );

      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Senha alterada com sucesso.')),
      );
    } on ApiException catch (error) {
      if (!mounted) return;
      _showMessage(error.message);
      setState(() => _loading = false);
    } catch (_) {
      if (!mounted) return;
      _showMessage('Não foi possível alterar a senha.');
      setState(() => _loading = false);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.all(AppSpacing.xl),
      backgroundColor: Colors.transparent,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: AppCard(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: AppColors.gold.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.lock_reset_rounded,
                        color: AppColors.goldDark,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Text(
                        'Alterar senha',
                        style: AppTextStyles.headingMedium,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Confirme a senha atual antes de definir uma nova.',
                  style: AppTextStyles.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.xl),
                TextField(
                  controller: _currentPassword,
                  obscureText: true,
                  enabled: !_loading,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.verified_user_outlined),
                    labelText: 'Senha atual',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _password,
                  obscureText: true,
                  enabled: !_loading,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.lock_outline),
                    labelText: 'Nova senha',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _confirmation,
                  obscureText: true,
                  enabled: !_loading,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.done_all_rounded),
                    labelText: 'Confirmar nova senha',
                  ),
                  onSubmitted: (_) => _loading ? null : _submit(),
                ),
                const SizedBox(height: AppSpacing.xl),
                Row(
                  children: [
                    Expanded(
                      child: AppSecondaryButton(
                        label: 'Cancelar',
                        onPressed:
                            _loading ? null : () => Navigator.of(context).pop(),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: AppPrimaryButton(
                        label: _loading ? 'Salvando...' : 'Salvar',
                        icon: Icons.check_rounded,
                        onPressed: _loading ? null : _submit,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfileAction {
  const _ProfileAction({
    required this.label,
    required this.icon,
    required this.onTap,
    this.danger = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final bool danger;
}
