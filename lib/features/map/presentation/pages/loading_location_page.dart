import 'package:cure_app/core/constants/route_names.dart';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/features/map/presentation/cubit/map_cubit.dart';
import 'package:cure_app/features/map/presentation/widgets/map_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoadingLocationPage extends StatefulWidget {
  const LoadingLocationPage({super.key});

  @override
  State<LoadingLocationPage> createState() => _LoadingLocationPageState();
}

class _LoadingLocationPageState extends State<LoadingLocationPage> {
  double radius = 60.r;
  double radius2 = 60.r;
  double radius3 = 60.r;

  int duration = 500;
  int duration2 = 700;
  int duration3 = 1000;

  @override
  void initState() {
    context.read<MapCubit>().getAllDoctorsByLocation();
    animatCircalLoading();
    super.initState();
  }

  void animatCircalLoading() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _animateOnce();
    });
  }

  void _animateOnce() {
    setState(() {
      radius = 428;
      radius2 = 300;
      radius3 = 200;
      duration3 = 1000;
    });

    // After the first cycle period, reduce the values
    Future.delayed(Duration(milliseconds: duration3 + 200), () {
      if (!mounted) return;
      setState(() {
        radius = 120;
        radius2 = 120;
        radius3 = 120;
        duration = 1000;
        duration3 = 500;
      });
    });

    // cycle return
    Future.delayed(
      Duration(milliseconds: duration + duration3 + duration3),
      () {
        if (mounted) {
          _animateOnce(); // loop
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const MapWidget(),
          Positioned.fill(
            child: Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              color: Colors.white.withValues(alpha: 0.5),
              child: Center(
                child: Stack(
                  children: [
                    _buildCircleLoading(radius: radius, duration: duration),
                    _buildCircleLoading(radius: radius2, duration: duration2),
                    _buildCircleLoading(radius: radius3, duration: duration3),
                    Align(
                      child: CircleAvatar(
                        radius: 60.r,
                        backgroundColor: AppColours.bordercolor,
                        backgroundImage: const AssetImage(
                          AppAssets.pfpPlaceholder,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          BlocListener<MapCubit, MapState>(
            listener: (context, state) {
              if (state is GetAllDoctorsSuccess) {
                Navigator.pushReplacementNamed(
                  context,
                  RouteNames.searchByLocation,
                  arguments: state.doctors,
                );
              }
            },
            child: Container(),
          ),
        ],
      ),
    );
  }

  Widget _buildCircleLoading({required double radius, required int duration}) {
    return Align(
      child: AnimatedContainer(
        width: radius,
        duration: Duration(milliseconds: duration),
        decoration: BoxDecoration(
          color: AppColours.primarycolor.withAlpha(15),
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
