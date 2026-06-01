import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/core/helpers/app_local_storage_helper.dart';
import 'package:cure_app/core/models/user_model.dart';
import 'package:cure_app/core/widgets/doctor_card.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
import 'package:cure_app/features/map/domain/entities/doctor_location_entity.dart';
import 'package:cure_app/features/map/presentation/cubit/map_cubit.dart';
import 'package:cure_app/features/map/presentation/widgets/location_search_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchByLocationPage extends StatefulWidget {
  const SearchByLocationPage({super.key, required this.doctors});
  final List<DoctorLocationEntity> doctors;

  @override
  State<SearchByLocationPage> createState() => _SearchByLocationPageState();
}

class _SearchByLocationPageState extends State<SearchByLocationPage> {
  final LocalStorageService _local = LocalStorageService();
  UserModel? user;

  @override
  void initState() {
    super.initState();
    user = _local.getCachedUser();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<MapCubit>(),
      child: Scaffold(
        appBar: LocationSearchAppBar(doctors: widget.doctors, user: user!),
        body: BlocBuilder<MapCubit, MapState>(
          builder: (context, state) {
            return ListView.builder(
              itemCount: widget.doctors.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 8.h,
                    horizontal: 16.w,
                  ),
                  child: DoctorCard(
                    isFavorite: widget.doctors[index].isFavourite!,
                    doctor: DoctorEntity(
                      id: widget.doctors[index].id,
                      fullName: widget.doctors[index].fullName,
                      about: widget.doctors[index].about,
                      imgUrl: widget.doctors[index].imgUrl,
                      specialityId: widget.doctors[index].specialityId,
                      specialistTitle: widget.doctors[index].specialistTitle,
                      address: widget.doctors[index].address,
                      rating: widget.doctors[index].rating,
                      distance: widget.doctors[index].distance,
                      isFavourite: widget.doctors[index].isFavourite,
                      price: widget.doctors[index].price,
                      startDate: widget.doctors[index].startDate,
                      endDate: widget.doctors[index].endDate,
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
