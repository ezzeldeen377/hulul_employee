import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/salary/detuction_details.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/salary/salary_details.dart';
import 'package:intl/intl.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';

class SalaryBody extends StatefulWidget {
   const SalaryBody({super.key});

  @override
  State<SalaryBody> createState() => _SalaryBodyState();
}

class _SalaryBodyState extends State<SalaryBody> {
  DateTime? selectedDate;

  @override
  Widget build(BuildContext context) {

    return Container(
      color: AppColors.white,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      child: Column(
        children: [
          if(selectedDate != null)
Text("راتب (${DateFormat('MMMM yyyy',"ar").format(selectedDate!)})",style: AppTextStyles.fontCairo18BlackSemiBold,),
          SalaryDetails(
            basedSalary: 3500,
            housingAllowance: 500,
            transportationAllowance: 500,
            otherAllowances: 200,
            totalSalary: 4700,
          ),
          SizedBox(height: 16.h),
          DetuctionDetails(
            deductions: 300,
            insurances: 200,
            delays: 50,
            totalDetuction: 550,
          ),
          SizedBox(height: 16.h),
          Text(
            "💰 الراتب الصافي: 4700 - 550 = 4150 ريال",
            style: AppTextStyles.fontCairo16BlackBold,
          ),

          SizedBox(height: 70.h),
          TextButton.icon(
            onPressed: () async {
               selectedDate = await showMonthPicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(2021),
                lastDate: DateTime(2026),
                monthPickerDialogSettings: MonthPickerDialogSettings(
                
                  dateButtonsSettings: PickerDateButtonsSettings(
                    monthTextStyle: AppTextStyles.fontCairo12SemiBlackBold,currentMonthTextColor:AppColors.gradientOrangeDark,currentYearTextColor: AppColors.gradientOrangeDark,
                    selectedMonthBackgroundColor: AppColors.gradientOrangeDark,
                    unselectedMonthsTextColor: AppColors.semiBlack,
                    yearTextStyle: AppTextStyles.fontCairo12SemiBlackBold,unselectedYearsTextColor:AppColors.semiBlack, 
                  ),
                  dialogSettings: const PickerDialogSettings(
                    dialogRoundedCornersRadius: 20,
                    dialogBackgroundColor: Colors.white,
                  ),
                  headerSettings: PickerHeaderSettings(headerAlignment: CrossAxisAlignment.center,
                    headerBackgroundColor: AppColors.white,
                    nextIcon: Icons.arrow_forward_ios,
                    previousIcon: Icons.arrow_back_ios,
                    headerIconsSize: 16.r,
                    headerCurrentPageTextStyle: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    headerSelectedIntervalTextStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey,
                    ),
                  ),
                  actionBarSettings: PickerActionBarSettings(
                    cancelWidget:  Text(
            'Cancel',
            style: AppTextStyles.fontCairo12OrangeBold
          ),
          confirmWidget: Text(
            'Confirm',
            style: AppTextStyles.fontCairo12SemiBlackBold
          )
                  )
                ),
              );
              setState(() {
                print(selectedDate);
              });
            },
            style: TextButton.styleFrom(overlayColor: AppColors.white),

            label: Text(
              "راتب كل شهر",
              style: AppTextStyles.fontCairo16BlackSemiBold.copyWith(
                color: AppColors.greenSuccess,
                decoration: TextDecoration.underline,
                decorationColor: AppColors.greenSuccess,
              ),
            ),
            icon: SvgPicture.asset(
              AppIcons.calenderFilled,
              width: 19.w,
              height: 19.h,
              colorFilter: ColorFilter.mode(
                AppColors.greenSuccess,
                BlendMode.srcIn,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
