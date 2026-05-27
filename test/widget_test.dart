import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:voyagemate/src/app.dart';

void main() {
  testWidgets('renders VoyageMate onboarding', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: VoyageMateApp()));
    await tester.pumpAndSettle();

    expect(find.text('VoyageMate'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
  });
}
