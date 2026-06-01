
import 'package:bloc/bloc.dart';
import 'package:cure_app/features/Doctors/domain/entities/available_slot_entity.dart';
import 'package:cure_app/features/booking/domain/entities/create_booking_entity.dart';
import 'package:cure_app/features/booking/domain/use%20cases/cancel_appointment_use_case.dart';
import 'package:cure_app/features/booking/domain/use%20cases/create_booking_use_case.dart';
import 'package:cure_app/features/booking/domain/use%20cases/get_available_slots_use_case.dart';
import 'package:cure_app/features/booking/domain/use%20cases/rescheduled_booking_use_case.dart';
import 'package:cure_app/features/booking/domain/use%20cases/search_booking_use_case.dart';
import 'package:equatable/equatable.dart';

part 'booking_state.dart';

class BookingCubit extends Cubit<BookingState> {
  // as "2025-11-13T00:00:00" but as DateTime
  DateTime? date;
  String? time;
  BookingCubit(
    this.bookingUseCase,
    this.searchBookingUseCase,
    this.availableSlotsUseCase,
    this.cancelAppointmentUseCase,
    this.rescheduleBookingUseCase,
  ) : super(BookingInitial());
  final CreateBookingUseCase bookingUseCase;
  final GetAvailableSlotsUseCase availableSlotsUseCase;
  final CancelAppointmentUseCase cancelAppointmentUseCase;
  final RescheduleBookingUseCase rescheduleBookingUseCase;
  final SearchBookingUseCase searchBookingUseCase;

  showPaymentMethods() {
    if (!isClosed) {
      emit(ShowPaymentMethods());
    }
  }

  selectDaySuccess({required List<AvailableSlotEntity> slots}) {
    if (!isClosed) {
      emit(SelectedDaySuccess(selectedDate: date!, slots: slots));
    }
  }

  createBooking({
    required int doctorId,
    required int slotId,
    required num amount,
    required String appointmentAt,
    required bool isStripe,
    required bool isCash,
  }) async {
    if (!isClosed) {
      emit(CreateBookingLoading());
    }
    var response = await bookingUseCase.createBooking(
      doctorId: doctorId,
      slotId: slotId,
      amount: amount,
      appointmentAt: appointmentAt,
      isStripe: isStripe,
      isPayPal: !isStripe,
      isCash: isCash,
    );

    response.fold(
      (failure) {
        if (!isClosed) {
          emit(CreateBookingFailure(message: failure.message));
        }
      },
      (success) {
        if (!isClosed) {
          emit(CreateBookingSuccess(bookingDetails: success));
        }
      },
    );
  }

  bool _isBooked = false;
  searchBooking({required String date}) async {
    if (!isClosed && !_isBooked) {
      emit(SearchBookingLoading());
    }
    var response = await searchBookingUseCase.search(date: date);

    response.fold(
      (failure) {
        if (!isClosed) {
          emit(SearchBookingFailure(message: failure.message));
        }
      },
      (success) {
        if (!isClosed) {
          _isBooked = true;
          emit(SearchBookingSuccess(bookings: success));
        }
      },
    );
  }

  getAvailableSlots({required int doctorID}) async {
    if (!isClosed) {
      emit(GetSlotsLoading());
    }
    var response = await availableSlotsUseCase.getAvailableSlots(
      doctorId: doctorID,
    );

    response.fold(
      (failure) {
        if (!isClosed) {
          emit(GetSlotsFailure(message: failure.message));
        }
      },
      (success) {
        if (!isClosed) {
          emit(GetSlotsSuccess(slots: success));
        }
      },
    );
  }

  cancelAppointment({required int bookingID}) async {
    if (!isClosed) {
      emit(CancelBookingLoading());
    }
    var response = await cancelAppointmentUseCase.cancelBooking(
      bookingID: bookingID,
    );

    response.fold(
      (failure) {
        if (!isClosed) {
          emit(CancelBookingFailure(message: failure.message));
        }
      },
      (success) {
        if (!isClosed) {
          emit(CancelBookingSuccess(booking: success));
        }
      },
    );
  }

  rescheduleAppointment({required int bookingID , required String appointmentAt}) async {
    if (!isClosed) {
      emit(RescheduleBookingLoading());
    }
    var response = await rescheduleBookingUseCase.rescheduleBooking(
      bookingID: bookingID,
      appointmentAt: appointmentAt
    );

    response.fold(
      (failure) {
        if (!isClosed) {
          emit(RescheduleBookingFailure(message: failure.message));
        }
      },
      (success) {
        if (!isClosed) {
          emit(RescheduleBookingSuccess(booking: success));
        }
      },
    );
  }
}
