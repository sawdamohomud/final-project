import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tesk/main.dart';

void main() {
  testWidgets('creates and completes a task', (WidgetTester tester) async {
    await tester.pumpWidget(const TodoApp());

    expect(find.text('All clear for now'), findsOneWidget);

    await tester.tap(find.text('New task'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byWidgetPredicate(
        (widget) =>
            widget is TextField &&
            widget.decoration?.hintText == 'e.g. Plan the week',
      ),
      'Review project',
    );
    await tester.tap(find.text('Save task'));
    await tester.pumpAndSettle();

    expect(find.text('Review project'), findsOneWidget);
    expect(find.text('Medium'), findsOneWidget);

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(ChoiceChip, 'Completed'));
    await tester.pumpAndSettle();
    expect(find.text('Review project'), findsOneWidget);
  });
}
