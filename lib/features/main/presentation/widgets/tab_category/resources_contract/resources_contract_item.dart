import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/alert_dialog.dart';
import 'package:hulul_employee/core/widgets/inapp_notification.dart';
import 'package:hulul_employee/features/main/data/models/contract_model.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/contract_dialog.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/custom_component.dart';

class ResourcesContractItem extends StatefulWidget {
  const ResourcesContractItem({super.key, required this.contract});
  final ContractModel contract;
  @override
  State<ResourcesContractItem> createState() => _ResourcesContractItemState();
}

class _ResourcesContractItemState extends State<ResourcesContractItem> {
  late ContractModel _contract;

@override
void initState() {
  super.initState();
  _contract = widget.contract;
}
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.lighterGrey,
        borderRadius: BorderRadius.circular(10.r),
      ),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 13.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _contract.title,
                style: AppTextStyles.fontCairo16SemiBlackSemiBold,
              ),
              CustomComponent(
                title: "عرض العهدة",
                onTap: () {
                  showCustomContractDialog(context, _contract);
                },
                iconPath: AppIcons.view,
              ),
            ],
          ),
          SizedBox(height: 20.h),
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10.r),
              topRight: Radius.circular(10.r),
            ),
            child: CachedNetworkImage(
              imageUrl: _contract.imageUrl,
              height: 100.h,
              width: double.infinity,
              fit: BoxFit.fitWidth,
              placeholder: (context, url) => const Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryOrange,
                  strokeWidth: 2,
                ),
              ),
              errorWidget: (context, url, error) => const Icon(
                Icons.error,
                color: Colors.red,
              ),
            ),
          ),
          SizedBox(height: 20.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomComponent(
                title: "استرجاع",

                onTap: () {
                  CustomAlertDialog.show(
                    context: context,
                    customContent: ContractDialog(
                      title: "استرجاع عهدة",
                      onSubmit: () {
                        changeContractStatus( "returned");
                        InAppNotification.showTopNotification(
                          context,
                          InAppNotification.successStyle("تم الارسال بنجاح"),
                        );
                         setState(() {
                        });
                      },
                    ),
                  );
                },
                iconPath: AppIcons.retrive,
                isDisabled: _contract.isReturned! || _contract.isDamaged!,
              ),
              CustomComponent(
                title: "تلف",
                onTap: () {
                  CustomAlertDialog.show(
                    context: context,
                    customContent: ContractDialog(
                      title: "عهدة تالفة",
                      onSubmit: () {
                        changeContractStatus( "damaged");
                        InAppNotification.showTopNotification(
                          context,
                          InAppNotification.successStyle("تم الارسال بنجاح"),
                        );
                        setState(() {
                          
                        });
                      },
                    ),
                  );
                },
                iconPath: AppIcons.damaged,
                isDisabled:_contract.isReturned! || _contract.isDamaged!,
              ),
            ],
          ),
          if(_contract.isDamaged!||_contract.isReturned!)
          SizedBox(height: 20.h),
          if (_contract.isReturned!)
            Row(
              children: [
                Icon(Icons.check, color: AppColors.greenSuccess),
                SizedBox(width: 10.w),
                Text(
                  "تم طلب “الاسترجاع”",
                  style: AppTextStyles.fontCairo14DBlackSemiBold,
                ),
              ],
            ),
          if (_contract.isDamaged!)
            Row(
              children: [
                Icon(Icons.check, color: AppColors.greenSuccess),
                SizedBox(width: 10.w),
                Text(
                  "تم طلب “تلف”",
                  style: AppTextStyles.fontCairo14DBlackSemiBold,
                ),
              ],
            ),
        ],
      ),
    );
  }

  void showCustomContractDialog(BuildContext context, ContractModel contract) {
    showDialog(
      barrierDismissible: true,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: AppColors.transparent,
          insetPadding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 10.w),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Text(
                  contract.title,
                  style: AppTextStyles.fontCairo16SemiBlackSemiBold,
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 22.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  imageUrl: contract.imageUrl,
                  fit: BoxFit.fill,
                  width: 345.w,
                  height: 592.h,
                  placeholder: (context, url) => const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryOrange,
                    ),
                  ),
                  errorWidget: (context, url, error) => const Icon(
                    Icons.error,
                    color: Colors.red,
                  ),
                ),
              ),

              // You can also add more information here if needed
            ],
          ),
        );
      },
    );
  }

 void changeContractStatus(String status) {
  setState(() {
    _contract = _contract.copyWith(
      isReturned: status == "returned",
      isDamaged: status == "damaged",
    );
  });
}
}
