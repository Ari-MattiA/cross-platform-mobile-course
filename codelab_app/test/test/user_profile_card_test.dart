import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:codelab_app/main.dart';

void main() {
  testWidgets(
    'UserProfileCard updates shared user name',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        ChangeNotifierProvider(
          create: (context) => MyAppState(),
          child: const MaterialApp(
            home: Scaffold(
              body: UserProfileCard(),
            ),
          ),
        ),
      );

      expect(find.textContaining('Guest'), findsOneWidget);

      await tester.enterText(
        find.byType(TextField),
        'Ari-Matti',
      );

      await tester.pump();

     expect(
  find.text('Current user: Ari-Matti'),
  findsOneWidget,
);
    },
  );
}