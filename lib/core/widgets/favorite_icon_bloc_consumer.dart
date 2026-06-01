import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/widgets/is_favorite.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_details_entity.dart';
import 'package:cure_app/features/Favorite/presentation/view%20model/Favorite%20Cubit/favorite_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class FavoriteIconBlocConsumer extends StatefulWidget {
  const FavoriteIconBlocConsumer({
    super.key,
    required this.doctor,
    this.isFavorite,
  });

  final DoctorDetailsEntity? doctor;
  final bool? isFavorite;

  @override
  State<FavoriteIconBlocConsumer> createState() =>
      _FavoriteIconBlocConsumerState();
}

class _FavoriteIconBlocConsumerState extends State<FavoriteIconBlocConsumer> {
  late bool favorite;
  @override
  void initState() {
    favorite = widget.isFavorite!;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FavoriteCubit, FavoriteState>(
      listenWhen: (previous, current) {
        return BlocProvider.of<FavoriteCubit>(context).lastFavoritedItemID ==
                widget.doctor!.id &&
            (current is AddToFavoriteSuccess ||
                current is RemoveFromFavoriteSuccess ||
                current is ChangeFavoriteFailure ||
                current is ChangeFavoriteLoading ||
                current is FavoriteInitial);
      },
      buildWhen: (previous, current) {
        return (current is AddToFavoriteSuccess ||
            current is RemoveFromFavoriteSuccess ||
            current is ChangeFavoriteFailure ||
            current is ChangeFavoriteLoading ||
            current is FavoriteInitial);
      },
      listener: (context, state) {
        if (state is AddToFavoriteSuccess) {
          favorite = true;
          Fluttertoast.showToast(
            msg: "Doctor Added To Favourites Successfully.",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            timeInSecForIosWeb: 1,

            backgroundColor: Colors.green.shade100.withAlpha(
              (0.9 * 255).round(),
            ),
            textColor: Colors.black,
            fontSize: 16.sp,
          );
        } else if (state is RemoveFromFavoriteSuccess) {
          favorite = false;
          Fluttertoast.showToast(
            msg: "Doctor Removed From Favourites Successfully.",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.green.shade100.withAlpha(
              (0.9 * 255).round(),
            ),
            textColor: Colors.black,
            fontSize: 16.sp,
          );
        } else if (state is ChangeFavoriteFailure) {
          Fluttertoast.showToast(
            msg: state.message,
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            timeInSecForIosWeb: 1,
            backgroundColor: const Color(0xffFFCDD2),
            textColor: Colors.black,
            fontSize: 16.sp,
          );
        }
      },
      builder: (context, state) {
        return (state is ChangeFavoriteLoading &&
                BlocProvider.of<FavoriteCubit>(context).lastFavoritedItemID ==
                    widget.doctor!.id)
            ? Align(
                alignment: Alignment.center,
                child: LoadingAnimationWidget.discreteCircle(
                  color: AppColours.primarycolor,
                  secondRingColor: const Color.fromARGB(255, 118, 159, 209),
                  thirdRingColor: Colors.grey,
                  size: 25.r,
                ),
              )
            : IgnorePointer(
                ignoring: state is ChangeFavoriteLoading,
                child: IsFavorite(
                  isFavorite: favorite,
                  onPressed: () {
                    context.read<FavoriteCubit>().changeFavorite(
                      doctor: widget.doctor!,
                    );
                  },
                ),
              );
      },
    );
  }
}
