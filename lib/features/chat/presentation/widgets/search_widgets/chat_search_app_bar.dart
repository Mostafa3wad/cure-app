import 'package:flutter/material.dart';
import '../../../../../core/theme/app_text_styles.dart';

class ChatSearchAppBar extends StatelessWidget {
  const ChatSearchAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text('Search', style: AppTextStyles.georgiaH3),
        ),
      ],
    );
  }
}
