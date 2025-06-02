import 'package:image_picker/image_picker.dart';

class ImagePickHelper {
  static final ImagePicker _picker = ImagePicker();

  /// Pick an image from gallery
  static Future<XFile?> pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );
      return image;
    } catch (e) {
      return null;
    }
  }

  /// Take a photo using camera
  static Future<XFile?> pickImageFromCamera() async {
    try {
      final XFile? photo = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
      );
      return photo;
    } catch (e) {
      return null;
    }
  }

  /// Pick multiple images from gallery
  static Future<List<XFile>?> pickMultipleImages() async {
    try {
      final List<XFile>? images = await _picker.pickMultiImage(
        imageQuality: 80,
      );
      return images;
    } catch (e) {
      return null;
    }
  }
}