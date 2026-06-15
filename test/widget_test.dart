import 'package:flutter_test/flutter_test.dart';

import 'package:ffos/main.dart';

void main() {
  testWidgets('shows FF TACTIX onboarding screen', (WidgetTester tester) async {
    await tester.pumpWidget(const FFOSApp());

    expect(find.text('BUILT FOR FF ESPORTS PLAYERS'), findsOneWidget);
    expect(find.text('FF TACTIX'), findsOneWidget);
    expect(
      find.text('The tactical companion for FF esports players.'),
      findsOneWidget,
    );
    expect(find.text('Plan.\nReview.\nGrow.'), findsOneWidget);
    expect(
      find.text(
        'Built for every FF esports player — from underdogs to champions.',
      ),
      findsOneWidget,
    );
    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('Learn More'), findsOneWidget);
  });
}
