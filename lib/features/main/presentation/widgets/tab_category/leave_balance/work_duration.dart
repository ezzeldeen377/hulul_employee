import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:intl/intl.dart';

class WorkDuration extends StatelessWidget {
  const WorkDuration({super.key, required this.date});

  final DateTime date;

  @override
  Widget build(BuildContext context) {
    final duration = _calculateDuration(date);

    return Container(
      margin:  EdgeInsets.symmetric(vertical: 20.h,),
      padding:  EdgeInsets.symmetric(vertical: 13.h, horizontal: 20.w),
      decoration: BoxDecoration(
        
        color: AppColors.lighterGrey,
        borderRadius: BorderRadius.circular(10.r),
        
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
               Text(
                'مدة العمل',
                style: AppTextStyles.fontCairo16SemiBlackSemiBold,
              ),
                        Text('منذ ${_formatDate(date)}',style: AppTextStyles.fontCairo12SemiBlackMedium,),

            ],
          ),
           SizedBox(height: 20.h),
       Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    _buildDurationItem('${duration['years']}', 'سنة'),
    
    SizedBox(
      height: 40.h,
      child: VerticalDivider(
        color: AppColors.grey,
        thickness: 1,
        width: 20,
      ),
    ),

    _buildDurationItem('${duration['months']}', 'أشهر'),

    SizedBox(
      height: 40.h,
      child: VerticalDivider(
        color: AppColors.grey,
        thickness: 1,
        width: 20,
      ),
    ),

    _buildDurationItem('${duration['days']}', 'يوم'),
  ],
),

        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }

  Map<String, int> _calculateDuration(DateTime startDate) {
    final now = DateTime.now();
    int years = now.year - startDate.year;
    int months = now.month - startDate.month;
    int days = now.day - startDate.day;

    if (days < 0) {
      months--;
      final previousMonth = DateTime(now.year, now.month, 0);
      days += previousMonth.day;
    }

    if (months < 0) {
      years--;
      months += 12;
    }

    return {
      'years': years,
      'months': months,
      'days': days,
    };
  }

  Widget _buildDurationItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: AppTextStyles.fontCairo22SemiBlackBold,
        ),
        Text(label,          style: AppTextStyles.fontCairo16SemiBlackSemiBold,
),
      ],
    );
  }
}
