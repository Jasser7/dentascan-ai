import 'package:image_picker/image_picker.dart';

import 'picker.dart';

/// Native builds use the platform image picker.
Future<ImagePick?> pickXray() async {
  final file = await ImagePicker()
      .pickImage(source: ImageSource.gallery, imageQuality: 95);
  if (file == null) return null;
  final bytes = await file.readAsBytes();
  return ImagePick(bytes, file.mimeType ?? 'image/jpeg');
}
