import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ffos/main.dart';

void main() {
  testWidgets('shows FF TACTIX onboarding screen', (WidgetTester tester) async {
    await tester.pumpWidget(const FFTactixApp());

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

  testWidgets('completes player setup with selected roles and IGL leadership', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const FFTactixApp());

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text("What's your primary role?"), findsOneWidget);
    final continueButton = find.widgetWithText(FilledButton, 'Continue');
    expect(tester.widget<FilledButton>(continueButton).onPressed, isNull);

    await tester.tap(find.text('Primary Rusher'));
    await tester.pump();
    expect(tester.widget<FilledButton>(continueButton).onPressed, isNotNull);

    await tester.ensureVisible(continueButton);
    await tester.pumpAndSettle();
    await tester.tap(continueButton);
    await tester.pumpAndSettle();

    expect(find.text('What other roles can you play?'), findsOneWidget);
    expect(find.text('Primary Rusher'), findsNothing);
    expect(
      find.text('Roles change. Adaptability is a strength.'),
      findsOneWidget,
    );
    expect(find.text('Previous'), findsOneWidget);

    await tester.tap(find.text('Sniper'));
    await tester.pump();
    await tester.ensureVisible(continueButton);
    await tester.pumpAndSettle();
    await tester.tap(continueButton);
    await tester.pumpAndSettle();

    expect(find.text('Are you the IGL of your team?'), findsOneWidget);
    expect(
      find.text(
        'The IGL is the player who makes the final calls during matches and scrims.\n\n'
        'They decide rotations, plans, and team decisions.',
      ),
      findsOneWidget,
    );
    expect(find.text('Previous'), findsOneWidget);
    await tester.tap(find.text('YES'));
    await tester.pumpAndSettle();

    expect(find.text('Your FF TACTIX Profile'), findsOneWidget);
    expect(find.text('Primary Role'), findsOneWidget);
    expect(find.text('Primary Rusher'), findsOneWidget);
    expect(find.text('Secondary Roles'), findsOneWidget);
    expect(find.text('Sniper'), findsOneWidget);
    expect(find.text('Leadership'), findsOneWidget);
    expect(find.text('Team IGL'), findsOneWidget);
    expect(find.text("You're shaping your team's journey."), findsOneWidget);
    expect(find.text('Previous'), findsOneWidget);
  });

  testWidgets(
    'allows skipping secondary roles and choosing non-IGL leadership',
    (WidgetTester tester) async {
      await tester.pumpWidget(const FFTactixApp());

      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Bomber'));
      await tester.pump();
      final continueButton = find.widgetWithText(FilledButton, 'Continue');
      await tester.ensureVisible(continueButton);
      await tester.pumpAndSettle();
      await tester.tap(continueButton);
      await tester.pumpAndSettle();

      final skipButton = find.text('Skip');
      await tester.ensureVisible(skipButton);
      await tester.pumpAndSettle();
      await tester.tap(skipButton);
      await tester.pumpAndSettle();
      final nonIglDecision = find.text('NO');
      await tester.ensureVisible(nonIglDecision);
      await tester.pumpAndSettle();
      await tester.tap(nonIglDecision);
      await tester.pumpAndSettle();

      expect(find.text('Bomber'), findsOneWidget);
      expect(find.text('None selected'), findsOneWidget);
      expect(find.text('Not Team IGL'), findsOneWidget);
      expect(find.text('Every role contributes to victory.'), findsOneWidget);
    },
  );

  testWidgets('previous actions move back through setup screens', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const FFTactixApp());

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sniper'));
    await tester.pump();
    final continueButton = find.widgetWithText(FilledButton, 'Continue');
    await tester.ensureVisible(continueButton);
    await tester.pumpAndSettle();
    await tester.tap(continueButton);
    await tester.pumpAndSettle();

    final previousButton = find.text('Previous');
    await tester.ensureVisible(previousButton);
    await tester.pumpAndSettle();
    await tester.tap(previousButton);
    await tester.pumpAndSettle();
    expect(find.text("What's your primary role?"), findsOneWidget);
  });
}
