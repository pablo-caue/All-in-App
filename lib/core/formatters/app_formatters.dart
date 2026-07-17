import 'package:intl/intl.dart';

import '../../shared/models/enums.dart';

final _currency = NumberFormat.currency(locale: 'pt_BR', symbol: r'R$');

String formatCurrency(double value) => _currency.format(value);

String formatDate(DateTime date) {
  final day = date.day.toString().padLeft(2, '0');
  final month = date.month.toString().padLeft(2, '0');
  return '$day/$month/${date.year}';
}

String roleLabel(UserRole role) {
  return switch (role) {
    UserRole.member => 'Membro',
    UserRole.visitor => 'Visitante',
    UserRole.musician => 'Músico',
    UserRole.volunteer => 'Voluntário',
    UserRole.leader => 'Líder',
    UserRole.treasury => 'Tesouraria',
    UserRole.pastor => 'Pastor',
    UserRole.admin => 'Administrador',
  };
}

String categoryLabel(OfferingCategoryType type) {
  return switch (type) {
    OfferingCategoryType.tithe => 'Dízimo',
    OfferingCategoryType.offering => 'Oferta',
    OfferingCategoryType.missions => 'Missões',
    OfferingCategoryType.building => 'Construção',
    OfferingCategoryType.others => 'Outros',
  };
}

String statusLabel(Object status) {
  return switch (status) {
    OfferingStatus.confirmed => 'Confirmado',
    OfferingStatus.pending => 'Pendente',
    OfferingStatus.rejected => 'Recusado',
    PrayerStatus.received => 'Recebido',
    PrayerStatus.praying => 'Em oração',
    PrayerStatus.answered => 'Respondido',
    PrayerStatus.closed => 'Encerrado',
    ScheduleStatus.confirmed => 'Confirmado',
    ScheduleStatus.pending => 'Pendente',
    ScheduleStatus.unavailable => 'Não posso',
    ScheduleStatus.substitutionRequested => 'Substituição solicitada',
    OrderStatus.received => 'Recebido',
    OrderStatus.preparing => 'Em preparo',
    OrderStatus.ready => 'Pronto',
    _ => status.toString(),
  };
}
