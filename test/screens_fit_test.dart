import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantry/core/routes/app_routes.dart';
import 'package:pantry/core/routes/on_generate_route.dart';
import 'package:pantry/core/themes/app_themes.dart';

const routes = [
  AppRoutes.introLogin,
  AppRoutes.onboarding,
  AppRoutes.entryPoint,
  AppRoutes.search,
  AppRoutes.searchResult,
  AppRoutes.cartPage,
  AppRoutes.savePage,
  AppRoutes.checkoutPage,
  AppRoutes.categoryDetails,
  AppRoutes.login,
  AppRoutes.signup,
  AppRoutes.loginOrSignup,
  AppRoutes.numberVerification,
  AppRoutes.forgotPassword,
  AppRoutes.passwordReset,
  AppRoutes.newItems,
  AppRoutes.popularItems,
  AppRoutes.bundleProduct,
  AppRoutes.bundleDetailsPage,
  AppRoutes.productDetails,
  AppRoutes.createMyPack,
  AppRoutes.orderSuccessfull,
  AppRoutes.orderFailed,
  AppRoutes.myOrder,
  AppRoutes.orderDetails,
  AppRoutes.coupon,
  AppRoutes.couponDetails,
  AppRoutes.profileEdit,
  AppRoutes.newAddress,
  AppRoutes.deliveryAddress,
  AppRoutes.notifications,
  AppRoutes.settingsNotifications,
  AppRoutes.settings,
  AppRoutes.settingsLanguage,
  AppRoutes.changePassword,
  AppRoutes.changePhoneNumber,
  AppRoutes.review,
  AppRoutes.submitReview,
  AppRoutes.drawerPage,
  AppRoutes.aboutUs,
  AppRoutes.termsAndConditions,
  AppRoutes.faq,
  AppRoutes.help,
  AppRoutes.contactUs,
  AppRoutes.paymentMethod,
  AppRoutes.paymentCardAdd,
];

void main() {
  setUpAll(() async {
    // Real glyph widths; the default test font would report false overflows.
    final loader = FontLoader('Plus Jakarta Sans');
    for (final weight in ['Light', 'Regular', 'Medium', 'Bold']) {
      final bytes = File('assets/fonts/PlusJakartaSans-$weight.ttf')
          .readAsBytesSync();
      loader.addFont(Future.value(ByteData.sublistView(bytes)));
    }
    await loader.load();
  });

  testWidgets('coupon names do not break mid-word', (tester) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.defaultTheme,
      onGenerateRoute: (settings) => RouteGenerator.onGenerate(
          settings.name == '/'
              ? const RouteSettings(name: AppRoutes.coupon)
              : settings),
    ));
    await tester.pump(const Duration(seconds: 1));

    // Each title is two words on two lines; needing a third means a word was
    // split in the middle and the second word is cut off.
    for (final title in [
      'Black\nCoffee',
      'Lifebuoy\nHandwash',
      'Oreo\nBiscuit',
      'Tuna\nFish',
    ]) {
      final paragraph = tester.renderObject<RenderParagraph>(find.text(title));
      expect(paragraph.didExceedMaxLines, isFalse, reason: title);
    }
  });

  for (final route in routes) {
    testWidgets('$route lays out on a 360 px phone', (tester) async {
      tester.view.physicalSize = const Size(360, 780);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final problems = <String>[];
      final previous = FlutterError.onError;
      FlutterError.onError =
          (details) => problems.add(details.toString());

      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.defaultTheme,
        onGenerateRoute: (settings) => RouteGenerator.onGenerate(
            settings.name == '/' ? RouteSettings(name: route) : settings),
      ));
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpWidget(const SizedBox.shrink());
      FlutterError.onError = previous;

      expect(problems, isEmpty);
    });
  }
}
