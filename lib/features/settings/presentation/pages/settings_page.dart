import 'package:cure_app/core/extenstions/extenstions.dart';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/utils/app_dialogs.dart';
import 'package:cure_app/core/utils/app_strings.dart';
import 'package:cure_app/features/settings/presentation/widgets/settings_options_list_widget.dart';
import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColours.backgroundcolor,
        title: Text(AppStrings.settingsTitle, style: AppTextStyles.georgiaH3),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            context.pop();
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SettingsOptionsListWidget(
              onDeleteAccTap: () => AppDialogs.showConfirmationDialog(
                context,
                title: AppStrings.deleteAcc,
                message: AppStrings.deleteAccountMessage,
                confirmText: AppStrings.deletebutton,
                onConfirm: () => context.pop(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
