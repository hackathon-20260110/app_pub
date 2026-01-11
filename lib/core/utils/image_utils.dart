import 'dart:convert';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class ImageUtils {
  static final ImagePicker _picker = ImagePicker();

  /// ギャラリーから画像を選択してBase64に変換
  static Future<String?> pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1920,
        imageQuality: 85,
      );

      if (image == null) return null;

      final bytes = await File(image.path).readAsBytes();
      final base64String = base64Encode(bytes);
      final mimeType = _getMimeType(image.path);

      return 'data:$mimeType;base64,$base64String';
    } catch (e) {
      return null;
    }
  }

  /// カメラから画像を撮影してBase64に変換
  static Future<String?> pickImageFromCamera() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1920,
        maxHeight: 1920,
        imageQuality: 85,
      );

      if (image == null) return null;

      final bytes = await File(image.path).readAsBytes();
      final base64String = base64Encode(bytes);
      final mimeType = _getMimeType(image.path);

      return 'data:$mimeType;base64,$base64String';
    } catch (e) {
      return null;
    }
  }

  /// 複数の画像を選択してBase64のリストに変換
  static Future<List<String>> pickMultipleImages({int maxImages = 9}) async {
    try {
      final List<XFile> images = await _picker.pickMultiImage(
        maxWidth: 1920,
        maxHeight: 1920,
        imageQuality: 85,
      );

      if (images.isEmpty) return [];

      final List<String> base64Images = [];
      for (int i = 0; i < images.length && i < maxImages; i++) {
        final bytes = await File(images[i].path).readAsBytes();
        final base64String = base64Encode(bytes);
        final mimeType = _getMimeType(images[i].path);
        base64Images.add('data:$mimeType;base64,$base64String');
      }

      return base64Images;
    } catch (e) {
      return [];
    }
  }

  /// ファイルパスからMIMEタイプを取得
  static String _getMimeType(String path) {
    final extension = path.split('.').last.toLowerCase();
    switch (extension) {
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      case 'gif':
        return 'image/gif';
      case 'webp':
        return 'image/webp';
      default:
        return 'image/jpeg';
    }
  }
}
