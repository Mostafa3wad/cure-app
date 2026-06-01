import 'dart:io';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:permission_handler/permission_handler.dart';

class ImageHelper {
  static final _picker = ImagePicker();

  static Future<File?> pickAndCropImage({required bool fromCamera}) async {
    final permission = fromCamera ? Permission.camera : Permission.photos;
    final status = await permission.request();

    if (status.isDenied || status.isPermanentlyDenied) {
      return null;
    }

    final pickedFile = await _picker.pickImage(
      source: fromCamera ? ImageSource.camera : ImageSource.gallery,
      imageQuality: 85,
    );

    if (pickedFile == null) return null;

    final croppedFile = await ImageCropper().cropImage(
      sourcePath: pickedFile.path,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Crop Image',
          toolbarColor: AppColours.primarycolor,
          aspectRatioPresets: [
            CropAspectRatioPreset.square,
            CropAspectRatioPreset.ratio4x3,
            CropAspectRatioPreset.original,
          ],
          toolbarWidgetColor: AppColours.backgroundcolor,
          hideBottomControls: false,
          lockAspectRatio: false,
        ),
        IOSUiSettings(
          title: 'Crop Image',
          aspectRatioPresets: [
            CropAspectRatioPreset.square,
            CropAspectRatioPreset.ratio4x3,
            CropAspectRatioPreset.original,
          ],
        ),
      ],
    );

    if (croppedFile == null) return null;

    return File(croppedFile.path);
  }
}
