import 'package:flutter_test/flutter_test.dart';
import 'package:anime_streaming_app/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const AnimeApp());
    expect(find.byType(AnimeApp), findsOneWidget);
  });
}
