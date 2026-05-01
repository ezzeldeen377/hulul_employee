import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';

class EmployeeDetailsTabContent extends StatefulWidget {
  const EmployeeDetailsTabContent({super.key, });

  @override
  State<EmployeeDetailsTabContent> createState() => _EmployeeDetailsTabContentState();
}

class _EmployeeDetailsTabContentState extends State<EmployeeDetailsTabContent> {
  final List<Employee> employees = [
    Employee(
      name: 'محمد احمد السيد',
      phone: '5555598422',
      imageUrl:
          'https://gratisography.com/wp-content/uploads/2024/11/gratisography-augmented-reality-800x525.jpg',
      heroTag: 'emp1',
    ),
    Employee(
      name: 'أحمد عبد الله',
      phone: '5555544332',
      imageUrl:
          'https://plus.unsplash.com/premium_photo-1664474619075-644dd191935f?fm=jpg&q=60&w=3000',
      heroTag: 'emp2',
    ),
  ];

  @override
Widget build(BuildContext context) {
  return ListView.separated(
    padding: EdgeInsets.zero,
    itemCount: employees.length,
    separatorBuilder: (_, __) => SizedBox(height: 15.h),
    itemBuilder: (context, i) {
      return buildEmployeeCard(context,employees[i],isFirst: i== 0);
    },
  );
}


}
class Employee {
  final String? name;
  final String? phone;
  final String? imageUrl;
  final String ?heroTag;

  Employee({
     this.name,
     this.phone,
     this.imageUrl,
     this.heroTag,
  });
  Employee copyWith({
    String? name,
    String? phone,
    String? imageUrl,
    String?heroTag,
  }) {
    return Employee(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      imageUrl: imageUrl ?? this.imageUrl,
      heroTag: heroTag ?? this.heroTag,
    );
  }
}
