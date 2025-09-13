import 'package:flutter_test/flutter_test.dart';
import 'package:kli/main.dart';
import 'package:network_image_mock/network_image_mock.dart';

void main() {
  testWidgets('App loads HomeScreen', (WidgetTester tester) async {
    // Wrap the test in mockNetworkImagesFor to mock all network images
    await mockNetworkImagesFor(() async {
      await tester.pumpWidget(const KliApp());

      // Let the widget tree build
      await tester.pumpAndSettle();

      // Check if FeedScreen title exists
      expect(find.text('Kli Feed'), findsOneWidget);
    });
  });
}
