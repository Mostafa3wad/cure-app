// ignore_for_file: use_build_context_synchronously

import 'dart:developer';
import 'package:cure_app/core/utils/app_dialogs.dart';
import 'package:cure_app/features/Home/presentation/view%20models/Home%20Cubit/home_cubit.dart';
import 'package:cure_app/features/booking/domain/entities/create_booking_entity.dart';
import 'package:cure_app/features/booking/presentation/view%20model/Booking%20Cubit/booking_cubit.dart';
import 'package:cure_app/features/booking/presentation/widgets/payment_success_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'dart:convert';

class OnlinePaymentPage extends StatefulWidget {
  const OnlinePaymentPage({
    super.key,
    required this.bookingDetails,
    required this.bookingCubit,
    required this.selectedDate,
  });
  final CreateBookingEntity bookingDetails;
  final BookingCubit bookingCubit;
  final ValueNotifier<DateTime> selectedDate;
  @override
  State<OnlinePaymentPage> createState() => _OnlinePaymentPageState();
}

class _OnlinePaymentPageState extends State<OnlinePaymentPage> {
  late WebViewController controller;
  @override
  void initState() {
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {},
          onPageFinished: (String url) async {
            // Inject JS to read page content
            final pageContent =
                await controller.runJavaScriptReturningResult(
                      "document.body.innerText",
                    )
                    as String?;
            if (pageContent != null &&
                (pageContent.contains("Payment Successful") ||
                    pageContent.contains("success"))) {
              try {
                final responseMap = jsonDecode(pageContent);
                log("Payment response: $responseMap");
                Navigator.pop(context, responseMap);
                Navigator.pop(context, responseMap);
                context.read<HomeCubit>().lastDate = DateTime.parse(
                  widget.bookingDetails.appointmentAt!,
                );
                log(
                  "With No Error After Payment ${context.read<HomeCubit>().lastDate.toString()}",
                );
                showDialog(
                  context: context,
                  builder: (context) {
                    return PaymentSuceessMessage(
                      selectedDate: widget.selectedDate,
                      bookingEntity: widget.bookingDetails,
                      doctorID: widget.bookingDetails.id!,
                      bookingCubit: widget.bookingCubit,
                      doctorName: widget.bookingDetails.doctorName,
                      date: DateFormat(
                        'EEEE, MMMM d',
                      ).format(widget.bookingCubit.date!),
                      time: widget.bookingCubit.time!,
                    );
                  },
                );
              } catch (e) {
                log("Could not parse response, returning raw content");
                context.read<HomeCubit>().lastDate = DateTime.parse(
                  widget.bookingDetails.appointmentAt!,
                );
                log(
                  "With Error After Payment ${context.read<HomeCubit>().lastDate.toString()}",
                );
                Navigator.pop(context, pageContent);
                Navigator.pop(context, pageContent);
                AppDialogs.showErrorDialog(context, message: e.toString());
              }
            }
          },

          onHttpError: (HttpResponseError error) {},

          onWebResourceError: (WebResourceError error) {
            AppDialogs.showErrorDialog(context, message: error.description);
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.bookingDetails.paymentUrl!));

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SafeArea(child: WebViewWidget(controller: controller)),
      ),
    );
  }
}
