import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class EditableRatingBar extends StatefulWidget {
  const EditableRatingBar({super.key, required this.yourRate});
  final ValueNotifier<num> yourRate;
  @override
  State<EditableRatingBar> createState() => _EditableRatingBarState();
}

class _EditableRatingBarState extends State<EditableRatingBar> {
  late num rate;
  @override
  void initState() {
    rate = widget.yourRate.value;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          Expanded(
            child: RatingBar.builder(
              allowHalfRating: true,
              itemSize: 32.r,
              itemBuilder: (context, index) =>
                  SvgPicture.asset(AppAssets.iconsReviewAndRatingIcon),
              onRatingUpdate: (value) {
                rate = num.parse(formatRating(value));
                widget.yourRate.value = rate;
                setState(() {});
              },
            ),
          ),
          Text(
            "$rate/5",
            style: AppTextStyles.georgiaH1.copyWith(
              color: AppColours.textcolor,
            ),
          ),
        ],
      ),
    );
  }

  String formatRating(double value) {
    final decimal = value - value.floor();

    double roundedValue;
    if (decimal == 0.5) {
      roundedValue = value; // keep .5 exactly
    } else if (decimal < 0.5) {
      roundedValue = value.floorToDouble(); // round down
    } else {
      roundedValue = value.ceilToDouble(); // round up
    }

    // 🧠 Convert to string without showing ".0" for integers
    if (roundedValue == roundedValue.roundToDouble()) {
      return roundedValue.toInt().toString();
    } else {
      return roundedValue.toStringAsFixed(1);
    }
  }
}
