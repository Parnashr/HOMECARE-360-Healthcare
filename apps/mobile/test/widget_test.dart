import 'package:flutter_test/flutter_test.dart';
import 'package:homecare_360/main.dart';

void main() {
  testWidgets('shows backend setup guidance when backend is not configured',
      (WidgetTester tester) async {
    await tester.pumpWidget(const HomeCare360App(backendReady: false));
    expect(find.text('Backend setup required. Configure Supabase dart-defines.'),
        findsOneWidget);
  });
}
