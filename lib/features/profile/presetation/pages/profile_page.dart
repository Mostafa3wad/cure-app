import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/core/extenstions/extenstions.dart';
import 'package:cure_app/core/helpers/app_local_storage_helper.dart';
import 'package:cure_app/core/utils/app_dialogs.dart';
import 'package:cure_app/core/utils/app_strings.dart';
import 'package:cure_app/features/Favorite/presentation/pages/favorite_page.dart';
import 'package:cure_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:cure_app/features/auth/presentation/pages/signin_page.dart';
import 'package:cure_app/features/payment/presentation/pages/payment_method_page.dart';
import 'package:cure_app/features/profile/data/mappers/profile_mapper.dart';
import 'package:cure_app/features/profile/domain/entities/profile_entity.dart';
import 'package:cure_app/features/profile/presetation/cubit/profile_cubit.dart';
import 'package:cure_app/features/profile/presetation/pages/edit_profile_page.dart';
import 'package:cure_app/features/profile/presetation/pages/faqs_page.dart';
import 'package:cure_app/features/profile/presetation/pages/privacy_policy_page.dart';
import 'package:cure_app/features/profile/presetation/widgets/profile_card_widget.dart';
import 'package:cure_app/features/profile/presetation/widgets/profile_options_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final LocalStorageService _localStorageService = sl<LocalStorageService>();
  ProfileEntity? user;
  @override
  void initState() {
    super.initState();
    user = _localStorageService.getCachedUser()?.toEntity();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MultiBlocListener(
        listeners: [
          BlocListener<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state is AuthLoading) {
                AppDialogs.showLoadingDialog(context);
              } else if (state is AuthError) {
                context.pop();
                AppDialogs.showErrorDialog(context, message: state.message);
              } else if (state is AuthSuccess) {
                context.pop();
                context.pushAndRemoveUntil(SigninPage());
              }
            },
          ),
          BlocListener<ProfileCubit, ProfileState>(
            listener: (context, state) {
              if (state is GetNotificationsSettingsState) {
                if (state.errorMessage != null) {
                  AppDialogs.showErrorDialog(
                    context,
                    message: state.errorMessage ?? '',
                  );
                }
              } else if (state is ToggleNotificationsState) {
                if (state.errorMessage != null) {
                  AppDialogs.showErrorDialog(
                    context,
                    message: state.errorMessage ?? '',
                  );
                } else if (state.successMessage != null) {
                  AppDialogs.showSuccessSnackbar(
                    context,
                    message: state.successMessage ?? '',
                  );
                }
              }
            },
          ),
        ],
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                SizedBox(height: 16.h),
                InkWell(
                  onTap: () {
                    context.pushTo(const EditProfilePage());
                  },
                  child: ProfileCardWidget(
                    name: user?.name,
                    address: user?.address,
                    imageUrl: user?.imgUrl,
                  ),
                ),
                SizedBox(height: 64.h),
                Expanded(
                  child: ProfileOptionsListWidget(
                    onLogoutTap: () => AppDialogs.showConfirmationDialog(
                      context,
                      title: AppStrings.logout,
                      message: AppStrings.logoutMessage,
                      confirmText: AppStrings.logoutbutton,
                      onConfirm: () => context.read<AuthCubit>().logout(),
                      onCancel: () => context.pop(),
                    ),
                    onFavoriteTap: () => context.pushTo(const FavoritePage()),
                    onPrivacyTap: () =>
                        context.pushTo(const PrivacyPolicyPage()),
                    onFaqTap: () => context.pushTo(const FaqsPage()),
                    onPaymentMethodTap: () =>
                        context.pushTo(const PaymentMethodPage()),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
