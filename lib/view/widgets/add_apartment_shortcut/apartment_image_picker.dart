import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ApartmentImagePicker {
  // اختيار صورة من المعرض
  static Future<void> pickImage({
    required int index,
    required List<XFile> images,
    required ImagePicker picker,
    required VoidCallback onUpdate,
  }) async {
    final XFile? selected = await picker.pickImage(source: ImageSource.gallery);
    if (selected != null) {
      if (index < images.length) {
        images[index] = selected;
      } else {
        images.add(selected);
      }
      onUpdate(); // لتحديث الواجهة
    }
  }

  // حذف صورة
  static void removeImage({
    required int index,
    required List<XFile> images,
    required VoidCallback onUpdate,
  }) {
    if (index < images.length) {
      images.removeAt(index);
      onUpdate();
    }
  }

  // ودجيت عرض الصور
  static Widget buildImageList({
    required List<XFile> images,
    required ImagePicker picker,
    required VoidCallback onUpdate,
  }) {
    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 5,
        itemBuilder: (context, index) {
          bool hasImage = index < images.length;

          return Container(
            width: 100,
            margin: const EdgeInsets.only(left: 10),
            child: Stack(
              children: [
                GestureDetector(
                  onTap: () => pickImage(
                    index: index,
                    images: images,
                    picker: picker,
                    onUpdate: onUpdate,
                  ),
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: hasImage ? Colors.blue : Colors.grey[300]!,
                        width: 1.5,
                      ),
                    ),
                    child: hasImage
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.file(
                              File(images[index].path),
                              fit: BoxFit.cover,
                            ),
                          )
                        : Icon(Icons.add_a_photo, color: Colors.blue[200]),
                  ),
                ),
                if (hasImage)
                  Positioned(
                    top: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () => removeImage(
                        index: index,
                        images: images,
                        onUpdate: onUpdate,
                      ),
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.close,
                            color: Colors.white, size: 18),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
