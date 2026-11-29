import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantry/core/constants/app_colors.dart';
import 'package:pantry/core/themes/app_themes.dart';
import 'package:pantry/main.dart';

List<File> dartFiles() => Directory('lib')
    .listSync(recursive: true)
    .whereType<File>()
    .where((f) => f.path.endsWith('.dart'))
    .toList();

/// Paths of the files under lib/ whose source matches [pattern].
List<String> libMatches(Pattern pattern) => [
      for (final f in dartFiles())
        if (f.readAsStringSync().contains(pattern)) f.path,
    ];

void main() {
  testWidgets('app is named Pantry', (tester) async {
    late MaterialApp app;
    await tester.pumpWidget(Builder(builder: (context) {
      app = const MyApp().build(context) as MaterialApp;
      return const SizedBox.shrink();
    }));

    expect(app.title, 'Pantry');
    expect(File('pubspec.yaml').readAsStringSync(), matches(RegExp(r'^name: pantry\s*$', multiLine: true)));
  });

  test('primary color is orange', () {
    expect(AppColors.primary, const Color(0xFFE8590C));
  });

  test('no dollar prices', () {
    expect(libMatches(RegExp(r'\\\$([0-9 ]|\$\{)')), isEmpty);
  });

  test('no remote URLs in lib', () {
    expect(libMatches(RegExp(r'https?://')), isEmpty);
  });

  test('every referenced asset exists', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    final reference = RegExp(r'assets/[A-Za-z0-9_./-]+\.(png|jpg|svg)');
    for (final file in dartFiles()) {
      for (final match in reference.allMatches(file.readAsStringSync())) {
        final path = match[0]!;
        final folder = path.substring(0, path.lastIndexOf('/') + 1);
        expect(File(path).existsSync(), isTrue,
            reason: '$path (in ${file.path})');
        expect(pubspec, contains('- $folder'), reason: '$folder not declared');
      }
    }
  });

  test('remote images folder is bundled', () {
    final images = Directory('assets/images/remote');
    expect(images.existsSync(), isTrue);
    expect(images.listSync(), isNotEmpty);
  });

  // Without a bundled Roboto the web engine downloads it from Google at startup.
  test('web fallback font is bundled', () {
    expect(File('pubspec.yaml').readAsStringSync(), contains('family: Roboto'));
    expect(File('assets/fonts/Roboto-Regular.ttf').existsSync(), isTrue);
  });

  // The screens are designed for phones and break when stretched to a desktop.
  test('web app renders into a phone-sized host element', () {
    expect(File('web/index.html').readAsStringSync(), contains('id="app"'));
    expect(File('web/flutter_bootstrap.js').readAsStringSync(),
        contains('hostElement'));
  });

  test('sample phone numbers are placeholders', () {
    expect(libMatches('(309)'), isEmpty);
  });

  test('no Apple developer team is set', () {
    final project =
        File('ios/Runner.xcodeproj/project.pbxproj').readAsStringSync();
    expect(project, isNot(contains('DEVELOPMENT_TEAM')));
  });

  // Characters missing from the bundled fonts must not be fetched from Google.
  // The local answer has to be a real font: the engine retries a failed
  // download forever.
  test('web engine gets fallback fonts from a bundled file', () {
    final url = RegExp(r"fontFallbackBaseUrl: '([^'?]+)\?[^']*'")
        .firstMatch(File('web/flutter_bootstrap.js').readAsStringSync());
    expect(url, isNotNull);
    // The build serves the pubspec asset `assets/x` at `assets/assets/x`.
    expect(url![1], startsWith('assets/assets/'));
    expect(File(url[1]!.substring('assets/'.length)).existsSync(), isTrue);
  });

  testWidgets('no bundled image is a blank placeholder', (tester) async {
    final blank = <String>[];
    await tester.runAsync(() async {
      for (final file in Directory('assets/images/remote')
          .listSync()
          .whereType<File>()) {
        final codec = await instantiateImageCodec(file.readAsBytesSync());
        final image = (await codec.getNextFrame()).image;
        final data = (await image.toByteData())!;
        final first = data.getUint32(0);
        var varied = false;
        for (var i = 4; i < data.lengthInBytes && !varied; i += 4) {
          varied = data.getUint32(i) != first;
        }
        if (!varied) blank.add(file.path);
      }
    });
    expect(blank, isEmpty);
  });

  test('font is declared', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    expect(pubspec, contains('family: Plus Jakarta Sans'));
    for (final weight in ['Light', 'Regular', 'Medium', 'Bold']) {
      final path = 'assets/fonts/PlusJakartaSans-$weight.ttf';
      expect(pubspec, contains(path));
      expect(File(path).existsSync(), isTrue, reason: path);
    }
    expect(AppTheme.defaultTheme.textTheme.bodyLarge?.fontFamily,
        'Plus Jakarta Sans');
  });
}
