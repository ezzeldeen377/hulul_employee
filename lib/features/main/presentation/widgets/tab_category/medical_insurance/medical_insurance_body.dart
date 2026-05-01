import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/medical_insurance/insurance_card.dart';

class MedicalInsuranceBody extends StatelessWidget {
  const MedicalInsuranceBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 10.h),
          InsuranceCard(status: InsuranceStatus.active),
          SizedBox(height: 10.h),
          InsuranceCard(status: InsuranceStatus.pending),
          SizedBox(height: 10.h),
          InsuranceCard(status: InsuranceStatus.expired),
        ],
      ),
    );
  }
}
