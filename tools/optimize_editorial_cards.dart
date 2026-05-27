import 'dart:io';

import 'package:image/image.dart' as img;

void main() {
  final projectRoot = Directory.current.path;
  final sourceDir = Directory('$projectRoot/assets/images/cards/editorial');
  final backupDir = Directory('$projectRoot/tools/card_image_sources/editorial');

  if (!sourceDir.existsSync()) {
    stderr.writeln('Editorial source folder not found: ${sourceDir.path}');
    exitCode = 1;
    return;
  }

  backupDir.createSync(recursive: true);

  final files = sourceDir
      .listSync()
      .whereType<File>()
      .where((file) => file.path.toLowerCase().endsWith('.png'))
      .toList()
    ..sort((a, b) => a.path.compareTo(b.path));

  if (files.isEmpty) {
    stdout.writeln('No PNG files found in ${sourceDir.path}.');
    return;
  }

  for (final file in files) {
    final bytes = file.readAsBytesSync();
    final decoded = img.decodeImage(bytes);
    if (decoded == null) {
      stderr.writeln('Skipping unreadable image: ${file.path}');
      continue;
    }

    final resized = _resizeToMaxDimension(decoded, 1440);
    final jpgPath = file.path.replaceFirst(RegExp(r'\.png$', caseSensitive: false), '.jpg');
    final jpgFile = File(jpgPath);
    jpgFile.writeAsBytesSync(img.encodeJpg(resized, quality: 84));

    final backupFile = File('${backupDir.path}/${file.uri.pathSegments.last}');
    if (!backupFile.existsSync()) {
      file.renameSync(backupFile.path);
    } else {
      file.deleteSync();
    }

    final newSizeMb = (jpgFile.lengthSync() / (1024 * 1024)).toStringAsFixed(2);
    stdout.writeln('Optimized ${jpgFile.uri.pathSegments.last} -> ${newSizeMb} MB');
  }
}

img.Image _resizeToMaxDimension(img.Image image, int maxDimension) {
  final width = image.width;
  final height = image.height;
  final longestSide = width > height ? width : height;

  if (longestSide <= maxDimension) {
    return image;
  }

  final scale = maxDimension / longestSide;
  final targetWidth = (width * scale).round();
  final targetHeight = (height * scale).round();

  return img.copyResize(
    image,
    width: targetWidth,
    height: targetHeight,
    interpolation: img.Interpolation.linear,
  );
}
