import 'dart:convert';
import 'dart:io';

// 画像のbase64エンコードを行う
String encodeImageToBase64WithMeta(File imageFile) {
  final bytes = imageFile.readAsBytesSync();
  final base64String = base64Encode(bytes);

  final extension = imageFile.path.split('.').last.toLowerCase();
  final mimeType = switch (extension) {
    'png' => 'image/png',
    'jpg' || 'jpeg' => 'image/jpeg',
    'gif' => 'image/gif',
    'webp' => 'image/webp',
    'bmp' => 'image/bmp',
    _ => 'application/octet-stream',
  };

  return 'data:$mimeType;base64,$base64String';
}
