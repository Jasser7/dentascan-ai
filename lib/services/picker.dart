import 'dart:typed_data';

import 'picker_stub.dart' if (dart.library.js_interop) 'picker_web.dart' as impl;

/// Picks an image and returns its bytes (web) or null when cancelled.
class ImagePick {
  final Uint8List bytes;
  final String mime;
  const ImagePick(this.bytes, this.mime);
}

Future<ImagePick?> pickXray() => impl.pickXray();
