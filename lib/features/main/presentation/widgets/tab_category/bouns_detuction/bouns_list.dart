import 'package:flutter/material.dart';
import 'package:hulul_employee/features/main/presentation/widgets/tab_category/bouns_detuction/bouns_detuction_item.dart';
class BounsDetuctionModel {
  final String amount;
  final String title;
  final DateTime date;
  final bool isBouns;

  BounsDetuctionModel({
    required this.amount,
    required this.title,
    required this.date,
    this.isBouns=true, 
  });
}

class BounsList extends StatelessWidget {
  const BounsList({super.key});

  @override
  Widget build(BuildContext context) {
    List<BounsDetuctionModel> bounsDetuctionList = [
      BounsDetuctionModel(amount: '100', title: 'مكافأة أداء ممتاز', date: DateTime.now(), isBouns: true),
      BounsDetuctionModel(amount: '300', title: 'مكافأة أداء ممتاز', date: DateTime.now(), isBouns: true),
      BounsDetuctionModel(amount: '700', title: 'مكافأة أداء ممتاز', date: DateTime.now(), isBouns: true),
      BounsDetuctionModel(amount: '200', title: 'مكافأة أداء ممتاز', date: DateTime.now(), isBouns: true),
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