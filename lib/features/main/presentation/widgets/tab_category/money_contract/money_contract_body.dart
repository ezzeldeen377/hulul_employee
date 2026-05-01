import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul_employee/core/constants/app_icons.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/widgets/alert_dialog.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/custom_category_button.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/money_contract/add_invoise_dialog.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/money_contract/custom_transaction_item.dart';
import 'package:intl/intl.dart';
class TransactionModel{
  String ammount;
  String date;
  String invoiseImage;
  
  TransactionModel({required this.ammount, required this.date, required this.invoiseImage});

}
class MoneyContractBody extends StatefulWidget {
   MoneyContractBody({super.key});

  @override
  State<MoneyContractBody> createState() => _MoneyContractBodyState();
}

class _MoneyContractBodyState extends State<MoneyContractBody> {
     double balance = 4000;

     List<TransactionModel> transactions = [
      
     ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(20.r),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 13.h),
            decoration: BoxDecoration(
              color: AppColors.lighterGrey,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "عهدة مالية",
                      style: AppTextStyles.fontCairo16SemiBlackSemiBold,
                    ),
                    Text(
                      DateFormat("d/M/yyyy").format(DateTime.now()),
                      style: AppTextStyles.fontCairo12WhiteMedium.copyWith(
                        color: AppColors.semiBlack,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                SvgPicture.asset(AppIcons.money),
                SizedBox(height: 20.h),
                RichText(text: TextSpan(
                  text: balance.toStringAsFixed(0),
                  style: AppTextStyles.fontCairo22SemiBlackBold,
                  children: [
                    TextSpan(text: " ريال سعودي", style: AppTextStyles.fontCairo16SemiBlackRegular,)
                  ]
                ))
              ],
            ),
          ),
          SizedBox(height: 16.h),
          ListView.separated(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: transactions.length,
            separatorBuilder: (context, index) => SizedBox(height: 16.h),
            padding: EdgeInsets.zero,
            itemBuilder: (context, index) {
              return CustomTransactionItem(
              
                amount: transactions[index].ammount,
                date: transactions[index].date,
                invoiseImage: transactions[index].invoiseImage, 
              );
            }
          ),
          SizedBox(height: 16.h),
          CustomCategoryButton(
            onTap: () async {
              final transaction=await CustomAlertDialog.show<TransactionModel>(context: context,customContent: AddInvoiseDialog(
                 
              ));
              if(transaction!=null){
                transactions.add(transaction);
                balance-=int.parse(transaction.ammount);
              }
              setState(() {
                print(transactions.length);
              });
            },
            title: "ارفاق فاتورة شراء",
            iconPath: AppIcons.file,
          )
        ],
      ),
    );
  }
}
