import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/core/extenstions/extenstions.dart';
import 'package:cure_app/features/center_home/presentation/pages/center_home.dart';
import 'package:cure_app/features/map/presentation/cubit/map_cubit.dart';
import 'package:cure_app/features/map/presentation/widgets/add_current_location_app_bar.dart';
import 'package:cure_app/features/map/presentation/widgets/confirm_location_button.dart';
import 'package:cure_app/features/map/presentation/widgets/current_location_button.dart';
import 'package:cure_app/features/map/presentation/widgets/map_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MapPage extends StatelessWidget {
  const MapPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<MapCubit>()..getAddress(),
      child: Scaffold(
        body: Stack(
          children: [
            const MapWidget(),
            const CurrentLocationButton(),
            const AnimatedCurrentLocationSearchBar(),
            const ConfirmLocationButton(),
            BlocListener<MapCubit, MapState>(
              listener: (context, state) {
                if (state is ConfirmNewLocationState) {
                  context.pushAndRemoveUntil(
                    const CenterHomePage(selectedIndex: 0),
                  );
                }
                if (state is LocationPermissionError) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.message)));
                }
              },
              child: const SizedBox(),
            ),
          ],
        ),
      ),
    );
  }
}
