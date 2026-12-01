import 'package:flutter_test/flutter_test.dart';

import 'package:gamana/main.dart';

void main() {
  testWidgets('Gamana app builds and shows login screen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const GamanaApp());
    await tester.pump();
    expect(find.textContaining('Gamana'), findsWidgets);
  });
}
