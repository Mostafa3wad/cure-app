// ignore_for_file: deprecated_member_use
import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cure_app/core/network/api_endpoints.dart';
import 'package:cure_app/core/helpers/image_helper.dart';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/utils/app_dialogs.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

class ProfilePictureWidget extends StatefulWidget {
  const ProfilePictureWidget({super.key, this.imageUrl, this.onImagePicked});
  final Function(File)? onImagePicked;
  final String? imageUrl;

  @override
  State<ProfilePictureWidget> createState() => _ProfilePictureWidgetState();
}

class _ProfilePictureWidgetState extends State<ProfilePictureWidget> {
  File? pickedImageFile;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        AppDialogs.showOptionsBottomSheet(
          context,
          title: 'Change Profile Picture',
          option1Text: 'Camera',
          option2Text: 'Gallery',
          onOption1: () async {
            final file = await ImageHelper.pickAndCropImage(fromCamera: true);
            if (file != null && widget.onImagePicked != null) {
              setState(() {
                widget.onImagePicked!(file);
                pickedImageFile = file;
              });
            }
          },
          onOption2: () async {
            final file = await ImageHelper.pickAndCropImage(fromCamera: false);
            if (file != null && widget.onImagePicked != null) {
              setState(() {
                widget.onImagePicked!(file);
                pickedImageFile = file;
              });
            }
          },
        );
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 125.w,
            height: 125.h,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.bottomRight,
                end: Alignment.topLeft,
                colors: [AppColours.primarycolor, AppColours.backgroundcolor],
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(4.w),
              child: ClipOval(
                child: pickedImageFile != null
                    ? Image.file(
                        pickedImageFile!,
                        fit: BoxFit.cover,
                        height: 120.h,
                        width: 120.w,
                      )
                    : CachedNetworkImage(
                        imageUrl: Uri.parse(
                          ApiEndpoints.baseUrl,
                        ).resolve(widget.imageUrl ?? '').toString(),
                        height: 120.h,
                        width: 120.w,
                        fit: BoxFit.fill,
                        errorWidget: (context, url, error) => Image.asset(
                          AppAssets.pfpPlaceholder,
                          fit: BoxFit.cover,
                        ),
                        placeholder: (context, url) => Container(
                          alignment: Alignment.center,
                          color: AppColours.bordercolor,
                          height: 120.h,
                          width: 120.w,
                          child: const Center(
                            child: CircularProgressIndicator(
                              color: AppColours.primarycolor,
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                AppColours.primarycolor,
                              ),
                            ),
                          ),
                        ),
                      ),
              ),
            ),
          ),
          Positioned(
            bottom: 4.h,
            right: 4.w,
            child: Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.8),
              ),
              child: SvgPicture.asset(
                AppAssets.iconsCamera,
                width: 20.w,
                height: 20.h,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<File?> pickAndCropImage(ImageSource source) async {
    final picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: source);
    if (pickedFile == null) return null;

    final croppedFile = await ImageCropper().cropImage(
      sourcePath: pickedFile.path,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Crop Image',
          aspectRatioPresets: [
            CropAspectRatioPreset.square,
            CropAspectRatioPreset.ratio4x3,
            CropAspectRatioPreset.ratio16x9,
          ],
          toolbarColor: Colors.blue,
          toolbarWidgetColor: Colors.white,
          initAspectRatio: CropAspectRatioPreset.square,
          lockAspectRatio: false,
        ),
        IOSUiSettings(
          title: 'Crop Image',
          aspectRatioPresets: [
            CropAspectRatioPreset.square,
            CropAspectRatioPreset.ratio4x3,
            CropAspectRatioPreset.ratio16x9,
          ],
        ),
      ],
    );

    if (croppedFile == null) return null;
    return File(croppedFile.path);
  }
}
