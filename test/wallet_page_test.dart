import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nagaa/features/wallet/presentation/pages/wallet_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('WalletPage renders correctly', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(360, 690);
    tester.view.devicePixelRatio = 1.0;

    // Initialize EasyLocalization
    await tester.runAsync(() async {
      // Mock EasyLocalization
      // In a real test we would use EasyLocalization.init() or similar
    });

    await tester.pumpWidget(
      MaterialApp(
        home: ScreenUtilInit(
          designSize: const Size(360, 690),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return const WalletPage();
          },
        ),
      ),
    );

    // Check for some key elements
    // Note: Since .tr() might not find keys, it will just return the key itself
    // unless we properly initialize easy_localization mock.
    // For a simple smoke test, we check if the widgets are present.

    expect(find.byType(WalletPage), findsOneWidget);
    expect(find.textContaining('Wallet'), findsWidgets); // titleKey is "Wallet".tr()
  });
}
