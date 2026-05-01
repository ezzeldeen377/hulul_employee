import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul_employee/core/config/global_cubit/global_cubit.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/core/di/di.dart';
import 'package:hulul_employee/core/theme/app_colors.dart';
import 'package:hulul_employee/core/theme/app_text_styles.dart';
import 'package:hulul_employee/core/utils/custom_toast.dart';
import 'package:hulul_employee/core/widgets/custom_button.dart';
import 'package:hulul_employee/core/widgets/custom_text_field.dart';
import 'package:hulul_employee/features/main/data/models/bank_account_model.dart';
import 'package:hulul_employee/features/main/presentation/cubit/bank_account/bank_account_cubit.dart';
import 'package:hulul_employee/features/main/presentation/cubit/bank_account/bank_account_state.dart';

class BankAccountBody extends StatelessWidget {
  const BankAccountBody({super.key});

  @override
  Widget build(BuildContext context) {
    final token = context.read<GlobalCubit>().state.token ?? '';
    return BlocProvider(
      create: (context) => getIt<BankAccountCubit>()..getBankAccount(token),
      child: const _BankAccountBodyView(),
    );
  }
}

class _BankAccountBodyView extends StatefulWidget {
  const _BankAccountBodyView();

  @override
  State<_BankAccountBodyView> createState() => _BankAccountBodyViewState();
}

class _BankAccountBodyViewState extends State<_BankAccountBodyView> {
  final _bankNameController = TextEditingController();
  final _accountNumberController = TextEditingController();
  final _ibanController = TextEditingController();
  final _accountHolderNameController = TextEditingController();
  final _currencyController = TextEditingController();
  final _statusController = TextEditingController();

  @override
  void dispose() {
    _bankNameController.dispose();
    _accountNumberController.dispose();
    _ibanController.dispose();
    _accountHolderNameController.dispose();
    _currencyController.dispose();
    _statusController.dispose();
    super.dispose();
  }

  void _updateControllers(BankAccount? account) {
    if (account != null) {
      _bankNameController.text = account.bankName ?? '';
      _accountNumberController.text = account.accountNumber ?? '';
      _ibanController.text = account.iban ?? '';
      _accountHolderNameController.text = account.accountHolderName ?? '';
      _currencyController.text =
          account.currency == 'SAR'
              ? " ﷼ الريال السعودي"
              : (account.currency ?? '');
      _statusController.text =
          account.status == 'active'
              ? " ✅  ${AppStrings.instance.active} "
              : AppStrings.instance.inactive;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BankAccountCubit, BankAccountState>(
      listener: (context, state) {
        if (state.status == ViewStatus.success) {
          _updateControllers(state.bankAccount);
        }
        if (state.updateStatus == ViewStatus.success) {
          CustomToast.showSuccess(
            AppStrings.instance.bankAccountUpdatedSuccessfully,
          );
        }
        if (state.updateStatus == ViewStatus.failure) {
          CustomToast.showFailure(
            state.errorMessage ?? AppStrings.instance.somethingWentWrong,
          );
        }
      },
      builder: (context, state) {
        if (state.status == ViewStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.status == ViewStatus.failure) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  state.errorMessage ?? AppStrings.instance.somethingWentWrong,
                  style: AppTextStyles.fontCairo14DarkBlueRegular,
                ),
                SizedBox(height: 10.h),
                CustomButton(
                  text: AppStrings.instance.retry,
                  onPressed: () {
                    final token = context.read<GlobalCubit>().state.token ?? '';
                    context.read<BankAccountCubit>().getBankAccount(token);
                  },
                ),
              ],
            ),
          );
        }

        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 27.w, vertical: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildFieldLabel(AppStrings.instance.bankName),
              SizedBox(height: 10.h),
              CustomTextField(
                controller: _bankNameController,
                verticalContentPadding: 12.h,
                filledColor: AppColors.lighterGrey,
                textStyle: AppTextStyles.fontCairo14DarkBlueRegular,
              ),
              SizedBox(height: 16.h),
              _buildFieldLabel(AppStrings.instance.accountNumber),
              SizedBox(height: 10.h),
              CustomTextField(
                controller: _accountNumberController,
                verticalContentPadding: 12.h,
                filledColor: AppColors.lighterGrey,
                textStyle: AppTextStyles.fontCairo14DarkBlueRegular,
              ),
              SizedBox(height: 16.h),
              _buildFieldLabel(AppStrings.instance.iban),
              SizedBox(height: 10.h),
              CustomTextField(
                controller: _ibanController,
                verticalContentPadding: 12.h,
                filledColor: AppColors.lighterGrey,
                textStyle: AppTextStyles.fontCairo14DarkBlueRegular,
              ),
              SizedBox(height: 16.h),
              _buildFieldLabel(AppStrings.instance.accountHolderName),
              SizedBox(height: 10.h),
              CustomTextField(
                controller: _accountHolderNameController,
                verticalContentPadding: 12.h,
                filledColor: AppColors.lighterGrey,
                textStyle: AppTextStyles.fontCairo14DarkBlueRegular,
              ),
              SizedBox(height: 16.h),
              _buildFieldLabel(AppStrings.instance.currency),
              SizedBox(height: 10.h),
              CustomTextField(
                controller: _currencyController,
                readOnly: true,
                verticalContentPadding: 12.h,
                filledColor: AppColors.lighterGrey,
                textStyle: AppTextStyles.fontCairo14DarkBlueRegular,
              ),
              SizedBox(height: 16.h),
              _buildFieldLabel(AppStrings.instance.accountStatus),
              SizedBox(height: 10.h),
              CustomTextField(
                controller: _statusController,
                readOnly: true,
                verticalContentPadding: 12.h,
                filledColor: AppColors.lighterGrey,
                textStyle: AppTextStyles.fontCairo14DarkBlueRegular,
              ),
              SizedBox(height: 30.h),
              CustomButton(
                text: AppStrings.instance.save,
                isLoading: state.updateStatus == ViewStatus.loading,
                onPressed: () {
                  final token = context.read<GlobalCubit>().state.token ?? '';
                  final updatedAccount = BankAccount(
                    bankName: _bankNameController.text,
                    accountNumber: _accountNumberController.text,
                    iban: _ibanController.text,
                    accountHolderName: _accountHolderNameController.text,
                    status: state.bankAccount?.status ?? 'active',
                    currency: state.bankAccount?.currency,
                  );
                  context.read<BankAccountCubit>().updateBankAccount(
                    token: token,
                    bankAccount: updatedAccount,
                  );
                },
              ),
              SizedBox(height: 20.h),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFieldLabel(String label) {
    return Text(label, style: AppTextStyles.fontCairo12GreyRegular);
  }
}
