import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:h2h_poca/main.dart';
import 'package:h2h_poca/models/app_state.dart';

void main() {
  testWidgets('H2H Poca app loads correctly', (WidgetTester tester) async {
    // Build app
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AppState(),
        child: const H2HPocaApp(),
      ),
    );

    // Tunggu semua widget selesai render
    await tester.pumpAndSettle();

    // Verifikasi app title muncul
    expect(find.text('H2H Poca'), findsOneWidget);

    // Verifikasi bottom navigation ada 4 tab
    expect(find.byIcon(Icons.home_outlined), findsOneWidget);
    expect(find.byIcon(Icons.photo_album_outlined), findsOneWidget);
    expect(find.byIcon(Icons.favorite_border_rounded), findsOneWidget);
    expect(find.byIcon(Icons.bar_chart_outlined), findsOneWidget);
  });
}