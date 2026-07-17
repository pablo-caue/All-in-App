import 'package:all_in_app/features/home/presentation/home_screen.dart';
import 'package:all_in_app/features/offerings/presentation/offerings_screens.dart';
import 'package:all_in_app/features/schedules/presentation/schedules_screen.dart';
import 'package:all_in_app/shared/models/enums.dart';
import 'package:all_in_app/shared/providers/app_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('Home renderiza atalhos principais', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: HomeScreen())));
    expect(find.text('Avisos'), findsOneWidget);
    expect(find.text('Cantina'), findsOneWidget);
    expect(find.text('Ofertas'), findsWidgets);
  });

  testWidgets('confirmação de escala altera estado visível', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: SchedulesScreen())));
    await tester.tap(find.text('Confirmar').first);
    await tester.pump();
    expect(find.text('Confirmado'), findsWidgets);
  });

  testWidgets('categoria de oferta abre fluxo visual', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: OfferingsScreen())));
    expect(find.text('Dízimo'), findsOneWidget);
    expect(find.text('Minha história'), findsOneWidget);
  });

  testWidgets('alternância de perfil muda estado do usuário', (tester) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.read(currentUserProvider.notifier).changeDemoRole(UserRole.musician);
    expect(container.read(currentUserProvider).role, UserRole.musician);
  });
}
