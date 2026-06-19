// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:product_app/main.dart';

void main() {
  testWidgets('exibe tela de login', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Acesso ao Sistema'), findsOneWidget);
    expect(find.text('Entrar'), findsOneWidget);
    expect(find.text('Usuário de teste: emilys\\nSenha: emilyspass'),
        findsOneWidget);
  });
}
