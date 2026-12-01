import 'package:image_picker/image_picker.dart';

class AvatarPickerService {
  final ImagePicker _picker = ImagePicker();

  Future<XFile?> pickAvatar() {
    return _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 85,
    );
  }
}
