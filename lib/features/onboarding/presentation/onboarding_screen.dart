import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/widgets/app_background.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;

  final _items = const [
    (
      'SUA IGREJA NA PALMA DA MÃO',
      'Acompanhe avisos, eventos, ministérios e tudo o que acontece na nave.',
      Icons.church
    ),
    (
      'SIRVA COM PROPÓSITO',
      'Consulte escalas, repertórios e confirme sua participação nos cultos.',
      Icons.volunteer_activism
    ),
    (
      'CONECTADOS EM TODO LUGAR',
      'Contribua, envie pedidos de oração e fortaleça sua caminhada com a igreja.',
      Icons.hub
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                      onPressed: () => context.go('/login'),
                      child: const Text('Pular')),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _controller,
                    onPageChanged: (value) => setState(() => _page = value),
                    itemCount: _items.length,
                    itemBuilder: (context, index) {
                      final item = _items[index];
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _OnboardingVisual(icon: item.$3, index: index),
                          const SizedBox(height: 34),
                          Text(item.$1,
                              textAlign: TextAlign.center,
                              style: AppTextStyles.displayLarge),
                          const SizedBox(height: 16),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 360),
                            child: Text(
                              item.$2,
                              textAlign: TextAlign.center,
                              style: AppTextStyles.bodyLarge
                                  .copyWith(height: 1.45),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var i = 0; i < _items.length; i++)
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        width: i == _page ? 28 : 8,
                        height: 8,
                        margin: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: i == _page ? AppColors.gold : AppColors.border,
                          borderRadius: BorderRadius.circular(99),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 18),
                AppPrimaryButton(
                  label: _page == _items.length - 1 ? 'Entrar' : 'Continuar',
                  icon: Icons.arrow_forward,
                  onPressed: () {
                    if (_page == _items.length - 1) {
                      context.go('/login');
                    } else {
                      _controller.nextPage(
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeOutCubic);
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OnboardingVisual extends StatelessWidget {
  const _OnboardingVisual({required this.icon, required this.index});

  final IconData icon;
  final int index;

  @override
  Widget build(BuildContext context) {
    final labels = switch (index) {
      0 => ['Avisos', 'Eventos', 'Ministérios'],
      1 => ['Escalas', 'Repertório', 'Equipe'],
      _ => ['Ofertas', 'Oração', 'Comunhão'],
    };
    return AppCard(
      padding: const EdgeInsets.all(18),
      highlight: true,
      child: SizedBox(
        height: 210,
        child: Column(
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.border),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColors.surfaceLight, AppColors.black],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      left: 18,
                      top: 18,
                      child: Icon(icon, size: 58, color: AppColors.gold),
                    ),
                    Positioned(
                      right: 18,
                      bottom: 18,
                      child: Text('ALL IN',
                          style: AppTextStyles.headingLarge
                              .copyWith(color: AppColors.white)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                for (final label in labels) ...[
                  Expanded(
                    child: Container(
                      height: 36,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceElevated,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Text(label,
                          style: AppTextStyles.label
                              .copyWith(color: AppColors.whiteSecondary)),
                    ),
                  ),
                  if (label != labels.last) const SizedBox(width: 8),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
