import 'package:flutter/material.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/bouns_detuction/bouns_detuction_item.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/bouns_detuction/bouns_list.dart';

class DetuctionList extends StatelessWidget {
  const DetuctionList({super.key});

  @override
  Widget build(BuildContext context) {
    List<BounsDetuctionModel> bounsDetuctionList = [
      BounsDetuctionModel(amount: '100', title: 'تأخير في الحضور', date: DateTime.now(), isBouns: false),
      BounsDetuctionModel(amount: '300', title: 'تأخير في الحضور', date: DateTime.now(), isBouns: false),
      BounsDetuctionModel(amount: '700', title: 'تأخير في الحضور', date: DateTime.now(), isBouns: false),
      BounsDetuctionModel(amount: '200', title: 'تأخير في الحضور', date: DateTime.now(), isBouns: false),
    ];
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: bounsDetuctionList.length,
      itemBuilder: (context, index) {
        return BounsDetuctionItem(bounsDetuction: bounsDetuctionList[index]);
      }
    );
  }
}