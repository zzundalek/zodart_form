import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Automates the font loading for all golden tests
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  setUpAll(() async {
    final font = rootBundle.load('assets/noto_sans_regular.ttf');
    final fontLoader = FontLoader('NonoSans')..addFont(font);
    await fontLoader.load();
  });

  await testMain();
}
