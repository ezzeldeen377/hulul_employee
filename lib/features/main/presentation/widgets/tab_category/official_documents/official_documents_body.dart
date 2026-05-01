import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/utils/image_pick_helper.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/custom_category_button.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/doucment_card.dart';
import 'package:image_picker/image_picker.dart';

class OfficialDocumentsBody extends StatefulWidget {
  const OfficialDocumentsBody({super.key});

  @override
  State<OfficialDocumentsBody> createState() => _OfficialDocumentsBodyState();
}

class _OfficialDocumentsBodyState extends State<OfficialDocumentsBody> {
  final Map<String, XFile?> _documents = {
    "رخصة القيادة": null,
    "الهوية القومية": null,
    "جواز السفر": null,
  };

  Future<void> _pickImage(String key) async {
    final image = await ImagePickHelper.pickImageFromGallery();
    if (image != null) {
      setState(() {
        _documents[key] = image;
      });
    }
  }

  Widget _buildDocumentItem(String title) {
    final file = _documents[title];
    return Column(
      children: [
        file == null
            ? CustomCategoryButton(
                onTap: () => _pickImage(title),
                title: "ارفاق $title",
                iconPath: AppIcons.doucment,
              )
            : DoucmentCard(title: title, imageUrl: file.path),
        SizedBox(height: 16.h),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
      child: Column(
        children: _documents.keys
            .map((title) => _buildDocumentItem(title))
            .toList(),
      ),
    );
  }
}
