import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/config/global_cubit/language_cubit.dart';
import 'package:hulul_employee/core/config/global_cubit/language_state.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';

class ChooseLanguageBottomSheet extends StatelessWidget {
  const ChooseLanguageBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, LanguageState>(
      builder: (context, state) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(AppStrings.instance.english),
                trailing:
                    state.currentLanguage == LanguageType.english
                        ? const Icon(Icons.check)
                        : null,
                onTap: () {
                  context.read<LanguageCubit>().changeLanguage(
                    LanguageType.english,
                  );
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: Text(AppStrings.instance.arabic),
                trailing:
                    state.currentLanguage == LanguageType.arabic
                        ? const Icon(Icons.check)
                        : null,
                onTap: () {
                  context.read<LanguageCubit>().changeLanguage(
                    LanguageType.arabic,
                  );
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
