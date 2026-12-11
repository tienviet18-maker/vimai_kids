import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// kids.vimai.jp is the top Google result for "vimai": it must carry the
/// ViMai brand and link back to vimai.jp.
void main() {
  final html = File('web/index.html').readAsStringSync();

  test('title carries the ViMai brand', () {
    final title = RegExp(r'<title>([^<]+)</title>').firstMatch(html)!.group(1)!;
    expect(title, startsWith('ViMai Kids'));
    expect(title, endsWith('| ViMai'));
  });

  test('static text links to vimai.jp and the App Store', () {
    expect(html, contains('id="seo-home"'));
    expect(html, contains('href="https://vimai.jp/"'));
    expect(html, contains('apps.apple.com/jp/app/vimai-kids/id6825573148'));
  });

  test('JSON-LD names ViMai as publisher', () {
    expect(html, contains('"publisher":{"@id":"https://vimai.jp/#organization"}'));
  });
}
