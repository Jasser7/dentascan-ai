import 'dart:async';
import 'dart:convert';
import 'dart:js_interop';
import 'dart:typed_data';

import 'picker.dart';

@JS('openXrayPicker')
external void _openPicker();

@JS('setXrayHandler')
external void _setHandler(JSFunction handler);

/// Opens the native file input declared in web/index.html and waits for a file.
Future<ImagePick?> pickXray() async {
  final completer = Completer<String?>();
  _setHandler(((JSString dataUrl) {
    if (!completer.isCompleted) completer.complete(dataUrl.toDart);
  }).toJS);
  _openPicker();
  final dataUrl = await completer.future.timeout(
    const Duration(minutes: 3),
    onTimeout: () => null,
  );
  if (dataUrl == null) return null;
  final comma = dataUrl.indexOf(',');
  final meta = dataUrl.substring(0, comma);
  final mime = meta.contains(':') && meta.contains(';')
      ? meta.split(':')[1].split(';')[0]
      : 'image/jpeg';
  return ImagePick(Uint8List.fromList(base64Decode(dataUrl.substring(comma + 1))), mime);
}
