import 'package:cure_app/core/constants/route_names.dart';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/features/chat/domain/entities/start_chat_entity.dart';
import 'package:cure_app/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class DoctorDetailsStartChat extends StatelessWidget {
  const DoctorDetailsStartChat({
    super.key,
    required this.doctorID,
    required this.image,
    required this.name,
  });
  final String doctorID;
  final String image;
  final String name;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        final cubit = context.read<ChatCubit>();
        cubit.startChat(doctorID);
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) {
            return BlocProvider.value(
              value: cubit,
              child: Dialog(
                backgroundColor: AppColours.backgroundcolor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: BlocListener<ChatCubit, ChatState>(
                  listener: (context, state) {
                    if (state is GetMessagesSuccess) {
                      Navigator.pop(context);
                      Navigator.pushNamed(
                        context,
                        RouteNames.chatDetail,
                        arguments: StartChatEntity(
                          id: state.messages.id,
                          image: image,
                          name: name,
                          receiverId: doctorID,
                        ),
                      );
                    }
                    if (state is ChatError) {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(state.message)));
                    }
                  },
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 30.h,
                        horizontal: 20.w,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircularProgressIndicator(
                            color: AppColours.primarycolor,
                            strokeWidth: 3.w,
                          ),
                          SizedBox(height: 20.h),
                          Text(
                            "Please wait...",
                            style: AppTextStyles.montserratButtonMedium
                                .copyWith(color: AppColours.textsecondarycolor),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
      icon: SvgPicture.asset(
        AppAssets.iconsChatIcon,
        colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
      ),
    );
  }
}
