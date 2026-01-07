import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class PhotoPicker extends StatelessWidget {
  final VoidCallback onTap;
  final XFile? selectedPhoto;
  const PhotoPicker({super.key, required this.onTap, this.selectedPhoto});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 55,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Row(
          children: [
            Container(
              width: 80,
              height: double.maxFinite,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  bottomLeft: Radius.circular(10),
                ),
              ),
              child: Text('Photo', style: TextStyle(color: Colors.white)),
              alignment: Alignment.center,
            ),
            Expanded(
              child: Text(
                selectedPhoto == null
                    ? 'No Photo Selected'
                    : selectedPhoto!.name,
                style: TextStyle(overflow: TextOverflow.ellipsis),
                maxLines: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
