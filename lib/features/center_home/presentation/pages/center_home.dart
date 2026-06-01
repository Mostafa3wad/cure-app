import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/features/Doctors/presentation/view%20model/Doctors%20Cubit/doctors_cubit.dart';
import 'package:cure_app/features/Home/presentation/view%20models/Home%20Cubit/home_cubit.dart';
import 'package:cure_app/features/Home/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:cure_app/features/Home/presentation/widgets/home_app_bar.dart';
import 'package:cure_app/features/Home/presentation/widgets/home_page_body.dart';
import 'package:cure_app/features/booking/presentation/pages/booking_page.dart';
import 'package:cure_app/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:cure_app/features/chat/presentation/pages/chat_list_page.dart';
import 'package:cure_app/features/profile/presetation/cubit/profile_cubit.dart';
import 'package:cure_app/features/profile/presetation/pages/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CenterHomePage extends StatefulWidget {
  const CenterHomePage({super.key, this.selectedIndex});
  final int? selectedIndex;
  @override
  State<CenterHomePage> createState() => _CenterHomePageState();
}

class _CenterHomePageState extends State<CenterHomePage> {
  int _selectedIndex = 0;
  late final PageController _pageController;
  final _profileCubit = sl<ProfileCubit>();

  final List<Widget> _pages = [
    const HomePageBody(),
    const MyBookingScreen(),
    BlocProvider(
      create: (context) => sl<ChatCubit>(),
      child: const ChatListPage(),
    ),
    const ProfilePage(),
  ];

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedIndex ?? 0;
    _pageController = PageController(initialPage: _selectedIndex);
    _profileCubit.getNotificationsSettings();

    context.read<HomeCubit>().getAllSpecialties();
    context.read<DoctorsCubit>().getNearestDoctors();
    //  _checkLocation(context);
  }

  // _checkLocation(BuildContext myContext) async {
  //   var user = await sl<LocalStorageService>().getCachedUser();
  //   if (user == null ||
  //       user.address.isEmpty ||
  //       (user.latitude == null && user.longitude == null) ||
  //       (user.longitude == 0 && user.latitude == 0)) {

  //   }
  // }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      _pageController.jumpToPage(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider<ProfileCubit>.value(value: _profileCubit)],
      child: Scaffold(
        appBar: _selectedIndex == 0 ? const HomeAppBar() : null,
        body: PageView(
          restorationId: "OLA",
          controller: _pageController,
          onPageChanged: (index) => setState(() => _selectedIndex = index),
          physics: const NeverScrollableScrollPhysics(),
          children: _pages,
        ),
        bottomNavigationBar: CustomBottomNavBar(
          selectedIndex: _selectedIndex,
          onTap: _onItemTapped,
        ),
      ),
    );
  }
}
