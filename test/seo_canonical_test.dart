import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Every static page served on kids.vimai.jp declares its own canonical URL.
/// Without it Search Console reports "Duplicate without user-selected canonical"
/// (Cloudflare Pages serves web/index.html for every unknown path).
void main() {
  const expected = {
    'web/index.html': 'https://kids.vimai.jp/',
    'web/privacy.html': 'https://kids.vimai.jp/privacy',
  };

  test('every web/*.html page is covered', () {
    final pages = Directory('web')
        .listSync()
        .whereType<File>()
        .map((f) => f.path.replaceAll('\\', '/'))
        .where((p) => p.endsWith('.html'))
        .toSet();
    expect(pages, expected.keys.toSet());
  });

  for (final entry in expected.entries) {
    test('${entry.key} has exactly one self canonical', () {
      final html = File(entry.key).readAsStringSync();
      final canonicals = RegExp(r'<link[^>]*rel="canonical"[^>]*href="([^"]+)"')
          .allMatches(html)
          .map((m) => m.group(1))
          .toList();
      expect(canonicals, [entry.value]);
    });
  }
}
