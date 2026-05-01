import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/common_build_widgets.dart';
import 'package:hulul_employee/features/main/data/models/attendance_model.dart';
import 'package:hulul_employee/features/main/presentation/cubit/attendance/attendance_cubit.dart';
import 'package:hulul_employee/features/main/presentation/cubit/attendance/attendance_state.dart';
import 'package:hulul_employee/core/di/di.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class AttendanceBody extends StatelessWidget {
  const AttendanceBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AttendanceCubit>()
        ..fetchAttendance(DateTime.now().month, DateTime.now().year),
      child: const _AttendanceBodyView(),
    );
  }
}

class _AttendanceBodyView extends StatefulWidget {
  const _AttendanceBodyView();

  @override
  State<_AttendanceBodyView> createState() => _AttendanceBodyViewState();
}

class _AttendanceBodyViewState extends State<_AttendanceBodyView> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  CalendarFormat _calendarFormat = CalendarFormat.month;

  final DateTime kFirstDay = DateTime.utc(2020, 1, 1);
  final DateTime kLastDay = DateTime.utc(2030, 12, 31);

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AttendanceCubit, AttendanceState>(
      builder: (context, state) {
        if (state.status == ViewStatus.loading) {
          return Padding(
            padding: EdgeInsets.only(top: 50.h),
            child: const Center(child: CircularProgressIndicator()),
          );
        }

        if (state.status == ViewStatus.failure) {
          return Padding(
            padding: EdgeInsets.only(top: 50.h),
            child: Center(
              child: Text(
                state.message ?? "حدث خطأ أثناء تحميل البيانات",
                style: AppTextStyles.fontCairo12SemiBlackBold,
              ),
            ),
          );
        }

        final data = state.data;
        AttendanceDayModel? selectedDayInfo;
        
        if (data != null && _selectedDay != null) {
          final formattedSelectedDate =
              DateFormat("yyyy-MM-dd").format(_selectedDay!);
          try {
            selectedDayInfo = data.days.firstWhere(
              (day) => day.date == formattedSelectedDate,
            );
          } catch (_) {
            selectedDayInfo = null;
          }
        }

        final currentMonthInfo = data?.summary;

        return Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColors.lighterGrey,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: TableCalendar(
                locale: "ar",
                calendarStyle: CalendarStyle(
                  selectedDecoration: BoxDecoration(
                    color: AppColors.orange,
                    shape: BoxShape.circle,
                  ),
                  todayDecoration: BoxDecoration(
                    color: AppColors.orange.withAlpha(100),
                    shape: BoxShape.circle,
                  ),
                ),
                headerStyle: HeaderStyle(
                  titleCentered: true,
                  formatButtonVisible: false,
                  titleTextStyle: AppTextStyles.fontCairo12SemiBlackBold,
                ),
                calendarBuilders: CalendarBuilders(
                  dowBuilder: (context, day) {
                    return Center(
                      child: Text(
                        DateFormat.E('ar').format(day), // E.g. "الأحد"
                        style: AppTextStyles.fontCairo10RegularBlue,
                      ),
                    );
                  },
                ),
                firstDay: kFirstDay,
                lastDay: kLastDay,
                focusedDay: _focusedDay,
                calendarFormat: _calendarFormat,
                selectedDayPredicate: (day) {
                  return isSameDay(_selectedDay, day);
                },
                onDaySelected: (selectedDay, focusedDay) {
                  if (!isSameDay(_selectedDay, selectedDay)) {
                    setState(() {
                      _selectedDay = selectedDay;
                      _focusedDay = focusedDay;
                    });
                  }
                },
                onFormatChanged: (format) {
                  if (_calendarFormat != format) {
                    setState(() {
                      _calendarFormat = format;
                    });
                  }
                },
                onPageChanged: (focusedDay) {
                  if (_focusedDay.month != focusedDay.month ||
                      _focusedDay.year != focusedDay.year) {
                    context.read<AttendanceCubit>().fetchAttendance(
                          focusedDay.month,
                          focusedDay.year,
                        );
                  }
                  setState(() {
                    _focusedDay = focusedDay;
                  });
                },
              ),
            ),
            SizedBox(height: 4.h),
            Container(
              color: AppColors.white,
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              child: selectedDayInfo == null
                  ? Text(
                      "لا يوجد بيانات لليوم المحدد",
                      style: AppTextStyles.fontCairo12GreyRegular,
                    )
                  : Column(
                      children: [
                        buildAttendanceTimeRow(
                          label: "وقت الحضور",
                          time: selectedDayInfo.checkInTime ?? "---",
                        ),
                        Divider(color: AppColors.lightGrey, thickness: 0.5),
                        buildAttendanceTimeRow(
                          label: "وقت الانصراف",
                          time: selectedDayInfo.checkOutTime ?? "---",
                        ),
                        Divider(color: AppColors.lightGrey, thickness: 0.5),
                        buildAttendanceTimeRow(
                          label: "الحالة",
                          time: selectedDayInfo.statusLabel,
                        ),
                      ],
                    ),
            ),
            SizedBox(height: 15.h),
            Container(
              color: AppColors.white,
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              child: currentMonthInfo == null
                  ? Text(
                      "لا يوجد بيانات لهذا الشهر",
                      style: AppTextStyles.fontCairo12GreyRegular,
                    )
                  : Column(
                      children: [
                        Text(
                          DateFormat.yMMMM('ar').format(
                              DateTime(_focusedDay.year, _focusedDay.month)),
                          style: AppTextStyles.fontCairo12SemiBlackBold,
                        ),
                        SizedBox(height: 4.h),
                        buildAttendanceTimeRow(
                          label: "عدد أيام الدوام",
                          time: "${currentMonthInfo.workDays} يوم",
                        ),
                        Divider(color: AppColors.lightGrey, thickness: 0.5),
                        buildAttendanceTimeRow(
                          label: "أيام تأخير",
                          time: "${currentMonthInfo.lateDays} ايام",
                        ),
                        Divider(color: AppColors.lightGrey, thickness: 0.5),
                        buildAttendanceTimeRow(
                          label: "أيام غياب",
                          time: "${currentMonthInfo.absentDays} ايام",
                        ),
                        Divider(color: AppColors.lightGrey, thickness: 0.5),
                        buildAttendanceTimeRow(
                          label: "انصراف مبكر",
                          time: "${currentMonthInfo.earlyLeaveDays} ايام",
                        ),
                      ],
                    ),
            ),
          ],
        );
      },
    );
  }
}
