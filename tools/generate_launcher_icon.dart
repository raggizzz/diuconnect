import 'dart:io';

import 'package:image/image.dart' as img;

void main() {
  final input = File(
    r'C:\Users\igorp\Documents\DiuConnect\assets\images\Beige_Minimal_Company_Logo_.png',
  );
  final output = File(
    r'C:\Users\igorp\Documents\DiuConnect\assets\images\app_launcher_icon.png',
  );

  final bytes = input.readAsBytesSync();
  final source = img.decodeImage(bytes);
  if (source == null) {
    stderr.writeln('Nao foi possivel decodificar a logo.');
    exit(1);
  }

  const size = 1024;
  final canvas = img.Image(width: size, height: size);
  final background = img.ColorRgb8(250, 244, 248);
  img.fill(canvas, color: background);

  final maxLogoWidth = (size * 0.82).round();
  final maxLogoHeight = (size * 0.82).round();
  final fitted = img.copyResize(
    source,
    width: source.width >= source.height ? maxLogoWidth : null,
    height: source.height > source.width ? maxLogoHeight : null,
    interpolation: img.Interpolation.cubic,
  );

  final x = ((size - fitted.width) / 2).round();
  final y = ((size - fitted.height) / 2).round();
  img.compositeImage(
    canvas,
    fitted,
    dstX: x,
    dstY: y,
    blend: img.BlendMode.alpha,
  );

  output.writeAsBytesSync(img.encodePng(canvas));
  stdout.writeln('Launcher icon gerado em ${output.path}');
}
