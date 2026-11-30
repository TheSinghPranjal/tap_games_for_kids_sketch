// Guards the layer boundaries described in README.md ("Architecture").
// Each layer may only depend on the layers listed for it; an import that
// crosses a boundary fails this test with the offending file and import.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Layer -> folders under lib/ it must never import.
const _forbidden = <String, List<String>>{
  'core': ['app', 'screens', 'ui', 'games', 'art'],
  'art': ['app', 'screens', 'ui', 'games', 'core/rewards', 'core/settings', 'core/audio'],
  'games': ['app', 'screens', 'ui'],
  'ui': ['screens', 'games'],
  'app': ['games'],
};

final _directive = RegExp(r'''^(?:import|export)\s+'([^']+)'.*;''', multiLine: true);

/// Resolves an import in [file] to a path relative to lib/, or null when it
/// points outside the app (dart:, flutter, other packages).
String? _resolve(File file, String uri) {
  const pkg = 'package:tap_games_for_kids_sketch/';
  if (uri.startsWith(pkg)) return uri.substring(pkg.length);
  if (uri.contains(':')) return null;
  final abs = File('${file.parent.path}/$uri').absolute.uri.normalizePath().path;
  final lib = Directory('lib').absolute.uri.path;
  return abs.startsWith(lib) ? abs.substring(lib.length) : null;
}

void main() {
  test('layers only depend inward', () {
    final violations = <String>[];
    final files = Directory('lib').listSync(recursive: true).whereType<File>().where((f) => f.path.endsWith('.dart'));
    for (final file in files) {
      final own = file.path.substring('lib/'.length);
      final layer = _forbidden.keys.where((l) => own.startsWith('$l/')).firstOrNull;
      if (layer == null) continue;
      for (final m in _directive.allMatches(file.readAsStringSync())) {
        final target = _resolve(file, m.group(1)!);
        if (target == null) continue;
        for (final banned in _forbidden[layer]!) {
          if (target.startsWith('$banned/')) violations.add('$own -> $target');
        }
      }
    }
    expect(violations, isEmpty, reason: 'Layer boundary crossed (see README "Architecture")');
  });

  test('no file imports the composition root', () {
    final offenders = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart') && f.path != 'lib/main.dart')
        .where((f) => _directive.allMatches(f.readAsStringSync()).any((m) => m.group(1)!.endsWith('main.dart')))
        .map((f) => f.path)
        .toList();
    expect(offenders, isEmpty);
  });
}
