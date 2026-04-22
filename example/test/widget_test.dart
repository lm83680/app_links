import 'package:app_links_example/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders app links labels', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.textContaining('Initial link:'), findsOneWidget);
    expect(find.textContaining('Latest link:'), findsOneWidget);
  });
}
