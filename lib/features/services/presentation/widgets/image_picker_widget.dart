import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:car_fix_app/core/texts/urls.dart';
import 'package:car_fix_app/core/utils/auth_helper.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../l10n/app_localizations.dart';

class ImagePickerWidget extends StatelessWidget {
  final File? imageFile;
  final String? imageUrl;
  final Function(File) onImageSelected;

  const ImagePickerWidget({
    super.key,
    this.imageFile,
    this.imageUrl,
    required this.onImageSelected,
  });

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      onImageSelected(File(pickedFile.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          builder: (context) => SafeArea(
            child: Wrap(
              children: [
                ListTile(
                  leading: const Icon(Icons.photo_library),
                  title: Text(l10n.gallerySource), // مفتاح جديد: المعرض
                  onTap: () {
                    _pickImage(ImageSource.gallery);
                    Navigator.of(context).pop();
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.photo_camera),
                  title: Text(l10n.cameraSource), // مفتاح جديد: الكاميرا
                  onTap: () {
                    _pickImage(ImageSource.camera);
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ),
        );
      },
      child: Container(
        height: 200,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.grey[300]!,
            style: BorderStyle.solid,
            width: 1,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: _buildImageContent(l10n),
        ),
      ),
    );
  }

  Widget _buildImageContent(AppLocalizations l10n) {
    if (imageFile != null) {
      return Image.file(imageFile!, fit: BoxFit.cover, width: double.infinity);
    } else if (imageUrl != null && imageUrl!.isNotEmpty) {
      return FutureBuilder<Map<String, String>>(
        future: AuthHelper.getAuthHeaders(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return _buildPlaceholder(l10n);
          }
          return CachedNetworkImage(
            imageUrl: "$BASE_URL/files/image/services/$imageUrl",
            fit: BoxFit.cover,
            width: double.infinity,
            httpHeaders: snapshot.data!,
            placeholder: (context, url) => _buildPlaceholder(l10n),
            errorWidget: (context, url, error) => _buildPlaceholder(l10n),
          );
        },
      );
    } else {
      return _buildPlaceholder(l10n);
    }
  }

  Widget _buildPlaceholder(AppLocalizations l10n) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.blue[50],
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.add_a_photo, color: Colors.blue, size: 32),
        ),
        const SizedBox(height: 12),
        Text(
          l10n.uploadPhotoLabel, // مفتاح جديد: رفع صورة
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.imageSupportHint, // مفتاح جديد: يدعم JPG، PNG...
          style: TextStyle(color: Colors.grey[600], fontSize: 12),
        ),
      ],
    );
  }
}
