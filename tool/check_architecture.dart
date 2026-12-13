import 'dart:io';

const maxLines = 120;

String? zoneOf(String path) {
  final parts = path.split('/');
  if (parts.length < 2 || parts.first != 'lib') return null;
  if (parts.length == 2) return 'main';
  if (parts[1] == 'mini_apps' && parts.length > 3) return 'mini_apps/${parts[2]}';
  return parts[1];
}

bool allowed(String from, String to) {
  if (from == to) return true;
  switch (from) {
    case 'main':
      return to == 'app';
    case 'app':
      return to == 'core' || to == 'features' || to.startsWith('mini_apps/');
    case 'features':
      return to == 'core';
    case 'core':
      return false;
    default:
      return from.startsWith('mini_apps/') && to == 'core';
  }
}

String normalize(String path) {
  final out = <String>[];
  for (final part in path.split('/')) {
    if (part == '.' || part.isEmpty) continue;
    if (part == '..') {
      if (out.isNotEmpty) out.removeLast();
    } else {
      out.add(part);
    }
  }
  return out.join('/');
}

void main() {
  final problems = <String>[];
  final importPattern = RegExp("^\\s*(?:import|export)\\s+'([^']+)'");
  final files = ['lib', 'test']
      .expand((dir) => Directory(dir).listSync(recursive: true))
      .whereType<File>()
      .where((f) => f.path.endsWith('.dart'));
  for (final file in files) {
    final path = file.path.replaceAll('\\', '/');
    final lines = file.readAsLinesSync();
    if (lines.length > maxLines) {
      problems.add('$path: ${lines.length} lines (max $maxLines)');
    }
    final from = zoneOf(path);
    if (from == null) continue;
    final dir = path.substring(0, path.lastIndexOf('/'));
    for (final line in lines) {
      final match = importPattern.firstMatch(line);
      if (match == null) continue;
      final target = match.group(1)!;
      String? resolved;
      if (target.startsWith('package:solnest/')) {
        resolved = 'lib/${target.substring('package:solnest/'.length)}';
      } else if (!target.contains(':')) {
        resolved = normalize('$dir/$target');
      }
      if (resolved == null) continue;
      final to = zoneOf(resolved);
      if (to != null && !allowed(from, to)) {
        problems.add('$path imports $resolved ($from must not import $to)');
      }
    }
  }
  if (problems.isEmpty) {
    stdout.writeln('Architecture OK (${files.length} files)');
    return;
  }
  problems.forEach(stderr.writeln);
  exit(1);
}
