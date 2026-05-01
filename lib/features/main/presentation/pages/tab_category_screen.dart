import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/helper/navigator.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/add_request/add_request_body.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/advances/advances_body.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/attendance/attendance_body.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/bank_account/bank_account_body.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/bouns_detuction/bouns_detuction_body.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/cars_contract/cars_contract_body.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/certification/certification_body.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/contracts/contracts_body.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/leave_balance/leave_balance_body.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/leave_request/leave_request_body.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/medical_insurance/medical_insurance_body.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/money_contract/money_contract_body.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/my_cv/my_cv_body.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/official_documents/official_documents_body.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/resources_contract/resources_contract_body.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/salary/salary_body.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/working_time/working_time_body.dart';

class TabCategoryScreen extends StatelessWidget {
  const TabCategoryScreen({super.key, required this.title, required this.index});
  final String title;
  final int index;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
              backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        surfaceTintColor: AppColors.background,
        automaticallyImplyLeading: false,
        title: Text(title,style: AppTextStyles.fontCairo18BlackSemiBold,),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () =>context.pop(),
            style: IconButton.styleFrom(
              shape: CircleBorder(
              ),
              side: const BorderSide(
                color: Colors.black,
              ),
            ),
            icon:  Icon(Icons.arrow_forward_ios,size: 12.r,),
          ),
        ],
        actionsPadding: EdgeInsets.symmetric(horizontal: 15.w),
      ),

      body:getContentBody() ,
    );
  }
  
  Widget getContentBody() {
    switch (index) {
      case 0:
        return const ResourcesContractBody();
      case 1:
        return const CarsContractBody();
      case 2:
        return  MoneyContractBody();
      case 3:
        return  const LeaveBalanceBody();
      case 4:
        return  const LeaveRequestBody();
      case 5:
        return  const BounsDetuctionBody();
      case 6:
        return  SalaryBody();
      case 7:
        return  const AdvancesBody();
      case 8:
        return  const AttendanceBody();
      case 9:
        return  const WorkingTimeBody();
      case 10:
        return  const MedicalInsuranceBody();
        case 11:
        return const AddRequestBody();
      case 12:
        return const ContractsBody();
        case 13:
        return const OfficialDocumentsBody();
        case 14:
        return const MyCvBody();
        case 16:
        return const CertificationBody();
        case 15:
        return const BankAccountBody();
      default:
        return const SizedBox.shrink();
    }
  }
  }
