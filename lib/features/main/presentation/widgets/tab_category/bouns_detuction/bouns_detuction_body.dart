import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/bouns_detuction/bouns_list.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/bouns_detuction/detuction_list.dart';

class BounsDetuctionBody extends StatefulWidget {
  const BounsDetuctionBody({super.key});

  @override
  State<BounsDetuctionBody> createState() => _BounsDetuctionBodyState();
}

class _BounsDetuctionBodyState extends State<BounsDetuctionBody> with TickerProviderStateMixin{
  late TabController controller;

  @override
  void initState() {
    super.initState();
    controller = TabController(length: 2, vsync: this);
    controller.addListener(() {
      if (controller.indexIsChanging) return; // Skip animation phase
      setState(() {}); // Rebuild on tab change
    });
  }  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15.w, ),
        child: Column(
          children: [
           TabBar(
      controller: controller,
      indicatorSize: TabBarIndicatorSize.tab,
      unselectedLabelStyle: AppTextStyles.fontCairo16DeepBlueGreyRegular,
      labelStyle: AppTextStyles.fontCairo16deepOrangeSemiBold,labelColor: AppColors.gradientOrangeDark,
      dividerHeight: 0,
      indicator: BoxDecoration(
        color: AppColors.thinGrey,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      tabs:  [
        Tab(
          child: FittedBox(fit: BoxFit.scaleDown, child: Text("المكافات")),
        ),
        Tab(
          child: FittedBox(fit: BoxFit.scaleDown, child: Text("الخصومات")),
        ),
      
      ],
      unselectedLabelColor: Colors.grey,
    ),
    Expanded(
                      child: AnimatedSize(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.thinGrey,
                            borderRadius: BorderRadiusDirectional.only(
                              bottomEnd: Radius.circular(25.r),
                              bottomStart: Radius.circular(25.r),
                              topStart: Radius.circular(controller.index==0?0:25.r),
                              topEnd: Radius.circular(controller.index==1?0:25.r),
                            ),
                          ),
                          child: IndexedStack(
                            index: controller.index,
                            children: [
                              BounsList(),
                              DetuctionList()                        ],
                          ),
                        ),
                      ),
                    ),
          ],
        ),
      ),
    );
  }
}