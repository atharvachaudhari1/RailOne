import 'package:flutter_test/flutter_test.dart';

import 'package:prtg/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const PRTGApp());
    await tester.pump();
  });
}
