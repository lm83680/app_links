import 'package:app_links/app_links.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('initial and latest links can be queried', (WidgetTester tester) async {
    final AppLinks plugin = AppLinks();

    expect(await plugin.getInitialLinkString(), isA<String?>());
    expect(await plugin.getLatestLinkString(), isA<String?>());
  });
}
