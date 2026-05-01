// import 'package:flutter/material.dart';
// import 'package:fl_chart/fl_chart.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:hulul_employee/core/constants/app_images.dart';
// import 'package:hulul_employee/core/theme/app_colors.dart';
// import 'package:hulul_employee/core/theme/app_text_styles.dart';
// import 'package:hulul_employee/core/constants/app_icons.dart';

// class HomeScreenPage extends StatefulWidget {
//   const HomeScreenPage({super.key});

//   @override
//   State<HomeScreenPage> createState() => _HomeScreenPageState();
// }

// class _HomeScreenPageState extends State<HomeScreenPage> {
//   int touchedIndex = -1;

//   final List<ChartData> chartData = [
//     ChartData('Completed', 25, Colors.green),
//     ChartData('In Progress', 35, Colors.blue),
//     ChartData('Pending', 20, Colors.orange),
//     ChartData('Cancelled', 20, Colors.red),
//   ];

//   final List<TaskModel> upcomingTasks = [
//     TaskModel(
//       title: 'Home Repair',
//       serviceType: 'Plumbing',
//       startTime: '10:30 AM',
//       image:AppImages.serviceImage,
//     ),
//     TaskModel(
//       title: 'Interior Painting',
//       serviceType: 'Decoration',
//       startTime: '01:15 PM',
//       image: AppImages.serviceImage,
//     ),
//     TaskModel(
//       title: 'Deep Cleaning',
//       serviceType: 'Housekeeping',
//       startTime: '03:45 PM',
//       image: AppImages.serviceImage,
//     ),
//     TaskModel(
//       title: 'Furniture Assembly',
//       serviceType: 'Installation',
//       startTime: '09:00 AM',
//       image: AppImages.serviceImage,
//     ),
//     TaskModel(
//       title: 'Furniture Assembly',
//       serviceType: 'Installation',
//       startTime: '09:00 AM',
//       image: AppImages.serviceImage,
//     ),
//     TaskModel(
//       title: 'Furniture Assembly',
//       serviceType: 'Installation',
//       startTime: '09:00 AM',
//       image: AppImages.serviceImage,
//     ),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.white,
//     appBar:   AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: Builder(
//           builder: (context) {
//             return GestureDetector(
//               onTap: () {
//                 Scaffold.of(context).openDrawer();
//               },
//               child: Container(
//                 margin: EdgeInsets.all(4.w),
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   image: DecorationImage(
//                     image: NetworkImage(
//                       "https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8dXNlciUyMHByb2ZpbGV8ZW58MHx8MHx8fDA%3D",
//                     ),
//                     fit: BoxFit.cover,
//                   ),
//                   border: Border.all(
//                     color: AppColors.primaryOrange,
//                     width: 2.w,
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//         actionsPadding: EdgeInsets.symmetric(horizontal: 13.w),
//         automaticallyImplyLeading: false,
//         title: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text("👋  صباح الخير", style: AppTextStyles.fontCairo14GreyRegular),
//             Text(" محمد ", style: AppTextStyles.fontCairo14DarkBlackMedium),
//           ],
//         ),
//         actions: [
//           Badge.count(
//             alignment: AlignmentDirectional.topEnd,
//             textColor: AppColors.deepBlack,
//             count: 1,
//             backgroundColor: AppColors.asscentOrange,
//             child: SvgPicture.asset(AppIcons.notification),
//           ),
//         ],
//         surfaceTintColor: AppColors.white,
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: EdgeInsets.all(16.w),
//             child: Row(
//               children: [
//                 Expanded(
//                   flex: 1,
//                   child: AspectRatio(
//                     aspectRatio: 1,
//                     child: PieChart(
//                       PieChartData(
//                         pieTouchData: PieTouchData(
//                           touchCallback: (FlTouchEvent event, pieTouchResponse) {
//                             setState(() {
//                               if (!event.isInterestedForInteractions ||
//                                   pieTouchResponse == null ||
//                                   pieTouchResponse.touchedSection == null) {
//                                 touchedIndex = -1;
//                                 return;
//                               }
//                               touchedIndex =
//                                   pieTouchResponse.touchedSection!.touchedSectionIndex;
//                             });
//                           },
//                         ),
//                         sections: chartData.asMap().entries.map((entry) {
//                           final index = entry.key;
//                           final data = entry.value;
//                           final isTouched = index == touchedIndex;
//                           final fontSize = isTouched ? 16.0 : 12.0;
//                           final radius = isTouched ? 80.0 : 70.0;

//                           return PieChartSectionData(
//                             color: data.color,
//                             value: data.percentage,
//                             title: '${data.percentage}%',
//                             radius: radius,
//                             titleStyle: TextStyle(
//                               fontSize: fontSize,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.white,
//                             ),
//                           );
//                         }).toList(),
//                       ),
//                     ),
//                   ),
//                 ),
//                 SizedBox(width: 16.w),
//                 Expanded(
//                   flex: 1,
//                   child: GridView.count(
//                     crossAxisCount: 2,
//                     mainAxisSpacing: 8.h,
//                     crossAxisSpacing: 8.w,
//                     childAspectRatio: 1.2,
//                     shrinkWrap: true,
//                     children: chartData.asMap().entries.map((entry) {
//                       final index = entry.key;
//                       final data = entry.value;
//                       final isTouched = index == touchedIndex;

//                       return GestureDetector(
//                         onTap: () {
//                           setState(() {
//                             touchedIndex = isTouched ? -1 : index;
//                           });
//                         },
//                         child: Container(
//                           // padding: EdgeInsets.all(8.w),
//                           decoration: BoxDecoration(
//                             color: data.color.withOpacity(0.1),
//                             borderRadius: BorderRadius.circular(8.r),
//                             border: Border.all(
//                               color: isTouched ? data.color : Colors.transparent,
//                               width: 2,
//                             ),
//                           ),
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Text(
//                                 data.title,
//                                 style: AppTextStyles.fontNotoSans12DeppBlackRegular
//                                     .copyWith(color: data.color),
//                                 textAlign: TextAlign.center,
//                               ),
//                               SizedBox(height: 4.h),
//                               Text(
//                                 '${data.percentage}%',
//                                 style: AppTextStyles.fontNotoSans10GreyExtraLight
//                                     .copyWith(color: data.color),
//                               ),
//                             ],
//                           ),
//                         ),
//                       );
//                     }).toList(),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 16.w),
//             child: Row(
//               children: [
//                 Text(
//                   'Upcoming Tasks',
//                   style: AppTextStyles.fontNotoSans18DarkBlackBold,
//                 ),
//                 const Spacer(),
//                 TextButton(
//                   onPressed: () {},
//                   child: Text(
//                     'View All',
//                     style: AppTextStyles.fontNotoSans12OrangeRegular,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Expanded(
//             child: ListView.builder(
//               padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
//               itemCount: upcomingTasks.length,
//               itemBuilder: (context, index) {
//                 final task = upcomingTasks[index];
//                 return TaskCard(task: task);
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class TaskCard extends StatelessWidget {
//   final TaskModel task;

//   const TaskCard({super.key, required this.task});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.only(bottom: 16.h),
//       padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
//       decoration: BoxDecoration(
//         color: AppColors.white,
//         borderRadius: BorderRadius.circular(12.r),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 10,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           // Task image
//          Container(
//             width: 80.w,
//             height: 80.w,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(8.r),
//               image: DecorationImage(
//                 image: AssetImage(AppImages.serviceImage),
//                 fit: BoxFit.cover,
//               ),
//             ),
//           ),
//           SizedBox(width: 16.w),
//           // Task details
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       task.title,
//                       style: AppTextStyles.fontNotoSans14DarkBlackBold,
//                     ),
//                     Container(
//                       padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
//                       decoration: BoxDecoration(
//                         color: AppColors.orange.withOpacity(0.1),
//                         borderRadius: BorderRadius.circular(4.r),
//                       ),
//                       child: Text(
//                         task.startTime,
//                         style: AppTextStyles.fontNotoSans10OrangeBold,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 4.h),
//                 Text(
//                   task.serviceType,
//                   style: AppTextStyles.fontNotoSans12GreyRegular,
//                 ),
//                 SizedBox(height: 4.h),
//                 Row(
//                   children: [
//                     Icon(Icons.access_time, color: AppColors.orange, size: 16.sp),
//                     SizedBox(width: 4.w),
//                     Text(
//                       'Today',
//                       style: AppTextStyles.fontNotoSans10GreyExtraLight,
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class ChartData {
//   final String title;
//   final double percentage;
//   final Color color;

//   ChartData(this.title, this.percentage, this.color);
// }

// class TaskModel {
//   final String title;
//   final String serviceType;
//   final String startTime;
//   final String image;

//   TaskModel({
//     required this.title,
//     required this.serviceType,
//     required this.startTime,
//     required this.image,
//   });
// }
