import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/widgets/alert_dialog.dart';
import 'package:hulul_employee/core/widgets/inapp_notification.dart';
import 'package:hulul_employee/features/main/data/models/contract_model.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/contract_dialog.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/custom_category_button.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/resources_contract/resources_contract_item.dart';

class CarsContractBody extends StatelessWidget {
  const CarsContractBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.white,
      child: Container(
        padding: EdgeInsets.all(20.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ResourcesContractItem(
              
              contract: ContractModel(
                title: "عهدة سيارة هوندا",
                imageUrl:
                    "https://t3.ftcdn.net/jpg/00/67/42/52/360_F_67425246_VWKIq4kReTrEmZC0nC3X4HpAQHgvMQMi.jpg",
              ),
            ),
            SizedBox(height: 16.h),
            ResourcesContractItem(
              contract: ContractModel(
                title:"عهدة سيارة ميتسوبيشي",
                imageUrl:
                    "https://t3.ftcdn.net/jpg/00/67/42/52/360_F_67425246_VWKIq4kReTrEmZC0nC3X4HpAQHgvMQMi.jpg",
              ),
            ),
            SizedBox(height: 20.h),
            CustomCategoryButton(
              onTap: () {
                CustomAlertDialog.show(
                  context: context,
                  customContent: ContractDialog(
                    title: "استلام عهدة",
                    cancelEnable: true,
                    buttonText: "استلام",
                    onSubmit: () {
                      InAppNotification.showTopNotification(
                        context,
                        InAppNotification.successStyle(
                          "تم استلام العهده بنجاح",
                        ),
                      );
                    },
                  ),
                );
              },
              title: "استلام",
              iconPath: AppIcons.recive,
            ),
          ],
        ),
      ),
    );
  }
}