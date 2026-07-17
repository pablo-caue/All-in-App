import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/formatters/app_formatters.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../shared/mock/mock_data.dart';
import '../../../shared/models/app_models.dart';
import '../../../shared/providers/app_providers.dart';

class CanteenScreen extends ConsumerWidget {
  const CanteenScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    return AppScaffold(
      title: 'Cantina de Hoje',
      actions: [
        IconButton(
          onPressed: () => context.push('/canteen/cart'),
          icon: Badge(label: Text('${cart.fold<int>(0, (sum, item) => sum + item.quantity)}'), child: const Icon(Icons.shopping_cart_outlined)),
        ),
      ],
      child: ListView(
        children: [
          Text('Domingo • 18h30 às 21h30', style: AppTextStyles.bodyMedium),
          const SizedBox(height: 16),
          _ProductCard(product: MockData.products.firstWhere((product) => product.featured), featured: true),
          const SizedBox(height: 18),
          const AppSectionHeader(title: 'OUTROS PRODUTOS'),
          ...MockData.products.where((product) => !product.featured).map((product) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _ProductCard(product: product),
              )),
        ],
      ),
    );
  }
}

class _ProductCard extends ConsumerWidget {
  const _ProductCard({required this.product, this.featured = false});

  final CanteenProduct product;
  final bool featured;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppCard(
      highlight: featured,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: featured ? 92 : 64,
            height: featured ? 92 : 64,
            decoration: BoxDecoration(
              color: AppColors.surfaceLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.restaurant, color: AppColors.gold),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.name, style: AppTextStyles.headingMedium),
                const SizedBox(height: 6),
                Text(product.description, style: AppTextStyles.bodyMedium),
                const SizedBox(height: 8),
                Text(formatCurrency(product.price), style: AppTextStyles.metric),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              ref.read(cartProvider.notifier).add(product);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Item adicionado ao carrinho.')));
            },
            icon: const Icon(Icons.add_circle, color: AppColors.gold),
          ),
        ],
      ),
    );
  }
}

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    final total = ref.read(cartProvider.notifier).total;
    return AppScaffold(
      title: 'Carrinho',
      showBack: true,
      child: ListView(
        children: [
          if (cart.isEmpty) const AppCard(child: Text('Seu carrinho está vazio.')),
          for (final item in cart)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: AppCard(
                child: Row(
                  children: [
                    Expanded(child: Text(item.product.name, style: AppTextStyles.bodyLarge)),
                    IconButton(onPressed: () => ref.read(cartProvider.notifier).remove(item.product), icon: const Icon(Icons.remove)),
                    Text('${item.quantity}'),
                    IconButton(onPressed: () => ref.read(cartProvider.notifier).add(item.product), icon: const Icon(Icons.add)),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 14),
          AppCard(
            child: Column(
              children: [
                _TotalLine(label: 'Subtotal', value: formatCurrency(total)),
                const _TotalLine(label: 'Taxa', value: r'R$ 0,00'),
                _TotalLine(label: 'Total', value: formatCurrency(total), strong: true),
              ],
            ),
          ),
          const SizedBox(height: 18),
          AppPrimaryButton(label: 'Reservar pedido', icon: Icons.check, onPressed: cart.isEmpty ? null : () => context.push('/canteen/checkout')),
        ],
      ),
    );
  }
}

class CheckoutScreen extends ConsumerWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    return AppScaffold(
      title: 'Revisão do pedido',
      showBack: true,
      child: ListView(
        children: [
          AppCard(child: Text('Pagamento simulado na retirada. Informe observações se necessário.', style: AppTextStyles.bodyLarge)),
          const SizedBox(height: 12),
          const TextField(maxLines: 3, decoration: InputDecoration(labelText: 'Observação')),
          const SizedBox(height: 18),
          AppPrimaryButton(
            label: 'Finalizar pedido',
            icon: Icons.receipt_long,
            onPressed: () {
              ref.read(orderProvider.notifier).create(cart);
              ref.read(cartProvider.notifier).clear();
              context.pushReplacement('/canteen/confirmed');
            },
          ),
        ],
      ),
    );
  }
}

class OrderConfirmedScreen extends ConsumerWidget {
  const OrderConfirmedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final order = ref.watch(orderProvider);
    return AppScaffold(
      title: 'Pedido confirmado',
      showBack: true,
      child: ListView(
        children: [
          Text('Pedido confirmado!', style: AppTextStyles.displayLarge),
          const SizedBox(height: 12),
          AppCard(
            highlight: true,
            child: Column(
              children: [
                Text(order?.password ?? 'A-023', style: AppTextStyles.displayLarge.copyWith(color: AppColors.gold, fontSize: 52)),
                Text('Retire seu pedido na cantina quando sua senha for chamada.', textAlign: TextAlign.center, style: AppTextStyles.bodyLarge),
                const SizedBox(height: 18),
                if (order != null) AppStatusChip(status: order.status),
              ],
            ),
          ),
          const SizedBox(height: 18),
          AppPrimaryButton(label: 'Atualizar status', icon: Icons.fast_forward, onPressed: () => ref.read(orderProvider.notifier).nextStatus()),
          const SizedBox(height: 12),
          AppSecondaryButton(label: 'Voltar para cantina', icon: Icons.restaurant, onPressed: () => context.go('/canteen')),
        ],
      ),
    );
  }
}

class _TotalLine extends StatelessWidget {
  const _TotalLine({required this.label, required this.value, this.strong = false});

  final String label;
  final String value;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        children: [
          Expanded(child: Text(label, style: strong ? AppTextStyles.headingMedium : AppTextStyles.bodyMedium)),
          Text(value, style: strong ? AppTextStyles.headingMedium : AppTextStyles.bodyLarge),
        ],
      ),
    );
  }
}
