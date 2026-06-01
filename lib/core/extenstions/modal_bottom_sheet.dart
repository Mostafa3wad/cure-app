import 'package:flutter/material.dart';

extension ModalBottomSheet on BuildContext {
  void bottomSheet(BuildContext context, Widget body) {
    showModalBottomSheet(
      context: context,
      showDragHandle: false,
      isScrollControlled: true,
      sheetAnimationStyle: const AnimationStyle(
        curve: Curves.fastLinearToSlowEaseIn,
        reverseCurve: Curves.fastOutSlowIn,
        duration: Duration(milliseconds: 300),
      ),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(this).size.height * 0.6,
      ),
      useSafeArea: true,
      elevation: 10,
      builder: (BuildContext context) {
        return SizedBox(width: MediaQuery.of(context).size.width, child: body);
      },
    );
  }
}
