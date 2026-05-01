import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
class ItemInputCard extends StatelessWidget {
  final VoidCallback onDelete;
  final VoidCallback onSave;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  final TextEditingController nameController;
  final TextEditingController priceController;
  final TextEditingController totalController;
  final int quantity;

  final bool isSelected;
  final ValueChanged<bool?> onSelectedChanged;

  const ItemInputCard({
    super.key,
    required this.onDelete,
    required this.onSave,
    required this.onIncrement,
    required this.onDecrement,
    required this.nameController,
    required this.priceController,
    required this.totalController,
    required this.quantity,
    required this.isSelected,
    required this.onSelectedChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Column(
        children: [
          /// Top Row (Checkbox & Delete)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Checkbox(
                value: isSelected,
                onChanged: onSelectedChanged,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5.r),
                ),
                fillColor: MaterialStateProperty.resolveWith((states) {
                  if (states.contains(MaterialState.selected)) {
                    return AppColors.green;
                  }
                  return Colors.white;
                }),
                side: BorderSide(color: AppColors.green, width: 1.5),
              ),
              GestureDetector(
                onTap: onDelete,
                child: SvgPicture.asset(AppIcons.delete),
              ),
            ],
          ),

          /// Name & Price Fields
          Row(
            children: [
              Expanded(child: _buildInput(nameController, 'اكتب اسم العنصر')),
              SizedBox(width: 10.w),
              Expanded(child: _buildInput(priceController, 'اكتب سعر الوحدة')),
            ],
          ),
          SizedBox(height: 10.h),

          /// Total & Quantity Row
          Row(
            children: [
              Expanded(child: _buildInput(totalController, 'الاجمالي')),
              SizedBox(width: 10.w),
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Row(
                    children: [
                      quantityButton('-', onDecrement),
                      Expanded(
                        child: Center(
                          child: Text(
                            '$quantity',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ),
                      ),
                      quantityButton('+', onIncrement),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInput(TextEditingController controller, String hint) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: TextField(
        controller: controller,
        textAlign: TextAlign.right,
        style: TextStyle(fontSize: 14.sp),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.grey),
        ),
      ),
    );
  }

 
}
 Widget quantityButton(String symbol, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28.w,
        height: 28.w,
        decoration: BoxDecoration(
          color: AppColors.greenSuccess,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Center(
          child: Text(
            symbol,
            style: TextStyle(
              fontSize: 18.sp,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }