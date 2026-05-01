import 'package:flutter/material.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/leave_balance/work_duration.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/leave_cart.dart';

class LeaveBalanceBody extends StatelessWidget {
  const LeaveBalanceBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Back button
            WorkDuration(date: DateTime(2023, 7, 1)),
        
            // Leave Balance Cards
            LeaveCard(
               title: 'اجازات سنوية',
              icon: "☀️",
              totalDays: 21,
              usedDays: 1,
              remainingDays: 20,
              index: 0,
            ),
        
            LeaveCard(
                title: 'اجازة مرضية',
              icon: "💊",
              totalDays: 10,
              usedDays: 1,
              remainingDays: 9,
              index: 1,
            ),
        
            LeaveCard(
               title: 'اجازة بدون راتب',
              icon: "🚫",
              totalDays: 20,
              usedDays: 0,
              remainingDays: 20,
              index: 2,
            ),
          ],
        ),
      ),
    );
  }

 
}
