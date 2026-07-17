import 'package:all_in_app/core/formatters/app_formatters.dart';
import 'package:all_in_app/shared/mock/mock_data.dart';
import 'package:all_in_app/shared/models/app_models.dart';
import 'package:all_in_app/shared/models/enums.dart';
import 'package:all_in_app/shared/providers/app_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('formata moeda brasileira', () {
    expect(formatCurrency(22), contains('22'));
    expect(formatCurrency(22), contains('R\$'));
  });

  test('calcula total do carrinho', () {
    final items = [
      CartItem(product: MockData.products.first, quantity: 2),
      CartItem(product: MockData.products.last, quantity: 1),
    ];
    expect(cartTotal(items), 47);
  });

  test('filtra avisos por categoria', () {
    final controller = NoticesController();
    final leadership = controller.filter(NoticeCategory.leaders);
    expect(leadership, isNotEmpty);
    expect(leadership.every((notice) => notice.category == NoticeCategory.leaders), isTrue);
  });

  test('altera status de escala', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.read(scheduleProvider.notifier).updateMember('Lucas Martins', ScheduleStatus.confirmed);
    expect(container.read(scheduleProvider).firstWhere((member) => member.name == 'Lucas Martins').status, ScheduleStatus.confirmed);
  });

  test('agrupa total de ofertas por categoria', () {
    final total = MockData.offerings
        .where((offering) => offering.category == OfferingCategoryType.offering)
        .fold<double>(0, (sum, offering) => sum + offering.amount);
    expect(total, 220);
  });
}
