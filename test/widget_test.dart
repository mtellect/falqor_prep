import 'package:flutter_test/flutter_test.dart';
import 'package:falqor_prep/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:falqor_prep/core/startup/startup_service.dart';
import 'package:falqor_prep/core/enums/api_environment_enum.dart';

void main() {
  testWidgets('App should load lesson screen', (WidgetTester tester) async {
    await StartUpService().initializeApp(environment: ApiEnvironmentEnum.dev);
    
    await tester.pumpWidget(const ProviderScope(child: FalqorPrepApp()));
    
    // Wait for animations to settle
    await tester.pumpAndSettle();
    
    expect(find.text('Candlestick Basics'), findsOneWidget);
    expect(find.text('CONTINUE'), findsOneWidget);
  });
}
