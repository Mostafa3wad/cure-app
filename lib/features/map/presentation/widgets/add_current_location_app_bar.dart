import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/widgets/custom_text_field.dart';
import 'package:cure_app/features/map/presentation/cubit/map_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class AnimatedCurrentLocationSearchBar extends StatefulWidget {
  const AnimatedCurrentLocationSearchBar({super.key});

  @override
  State<AnimatedCurrentLocationSearchBar> createState() =>
      _AnimatedCurrentLocationSearchBarState();
}

class _AnimatedCurrentLocationSearchBarState
    extends State<AnimatedCurrentLocationSearchBar> {
  bool _isSearching = false;
  final _focus = FocusNode();
  final _controller = TextEditingController();

  @override
  void dispose() {
    _focus.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _startSearch() {
    setState(() => _isSearching = true);
    Future.delayed(const Duration(milliseconds: 180), () {
      if (mounted) _focus.requestFocus();
    });
  }

  void _stopSearch() {
    setState(() => _isSearching = false);
    _controller.clear();
    _focus.unfocus();
  }

  void _submit(String q) {
    // todo: Link here to the actual search process
    // context.read<LocationCubit>().locationSearch(q);
    _stopSearch();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 70.h,
      left: 0,
      right: 0,
      child: AnimatedContainer(
        alignment: Alignment.center,
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeInOutCubic,
        height: _isSearching ? 72.h : 96.h,
        width: 396.w,
        margin: EdgeInsets.symmetric(horizontal: 16.w),
        padding: EdgeInsets.symmetric(
          horizontal: 12.w,
          vertical: _isSearching ? 8.h : 12.h,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(_isSearching ? 24.r : 10.r),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),

        child: _isSearching ? _buildSearchBar(context) : _buildAppBar(context),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Current location', style: AppTextStyles.georgiaButton),
            BlocBuilder<MapCubit, MapState>(
              builder: (context, state) {
                if (state is GetCurrentLocationSuccess ||
                    state is LocationSelected ||
                    state is GetLastAddress) {
                  final addr = context.read<MapCubit>().address ?? '';
                  return Row(
                    children: [
                      Image.asset(
                        AppAssets.iconsAppBarLocationIcon,
                        width: 18.w,
                        height: 18.h,
                        color: AppColours.primarycolor,
                      ),
                      SizedBox(width: 6.w),
                      SizedBox(
                        width: 220.w,
                        child: Text(
                          addr,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.montserratCaption.copyWith(
                            color: AppColours.primarycolor,
                          ),
                        ),
                      ),
                    ],
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ],
        ),
        IconButton(
          onPressed: _startSearch,
          icon: SvgPicture.asset(
            AppAssets.search,
            colorFilter: const ColorFilter.mode(
              AppColours.secondarycolor,
              BlendMode.modulate,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return CustomTextField(
      hintText: 'Search for your location',
      prefixIconPath: AppAssets.search,
      focusNode: _focus,
      onFieldSubmitted: _submit,
      onChanged: (q) {
        // todo: add search funtionl
      },
    );
  }
}
