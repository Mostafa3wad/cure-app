part of 'booking_cubit.dart';

sealed class BookingState extends Equatable {
  const BookingState();

  @override
  List<Object> get props => [];
}

final class BookingInitial extends BookingState {}

final class ShowPaymentMethods extends BookingState {}

final class PaymentMethodsSelected extends BookingState {}

//final class ShowDaysState extends BookingState {}

final class SelectedDaySuccess extends BookingState {
  final DateTime selectedDate;
  final List<AvailableSlotEntity> slots;

  const SelectedDaySuccess({required this.selectedDate, required this.slots});
}

final class ShowTimesState extends BookingState {
  final DateTime selectedDate;

  const ShowTimesState({required this.selectedDate});
}

// final class ShowTimeSlots extends BookingState {
//   final DateTime? date;
//   final String? time;

//   const ShowTimeSlots({required this.date, required this.time});
// }

final class PaySuccess extends BookingState {
  final DateTime? date;
  final String? time;

  const PaySuccess({required this.date, required this.time});
}

final class CreateBookingSuccess extends BookingState {
  final CreateBookingEntity bookingDetails;

  const CreateBookingSuccess({required this.bookingDetails});
}

final class CreateBookingFailure extends BookingState {
  final String message;

  const CreateBookingFailure({required this.message});
}

final class CreateBookingLoading extends BookingState {}

final class GetSlotsSuccess extends BookingState {
  final List<AvailableSlotEntity> slots;

  const GetSlotsSuccess({required this.slots});
}

final class GetSlotsFailure extends BookingState {
  final String message;

  const GetSlotsFailure({required this.message});
}

final class GetSlotsLoading extends BookingState {}

final class SearchBookingSuccess extends BookingState {
  final List<CreateBookingEntity> bookings;

  const SearchBookingSuccess({required this.bookings});
  @override
  List<Object> get props => [bookings];
}

final class SearchBookingFailure extends BookingState {
  final String message;

  const SearchBookingFailure({required this.message});
}

final class SearchBookingLoading extends BookingState {}

final class CancelBookingSuccess extends BookingState {
  final CreateBookingEntity booking;

  const CancelBookingSuccess({required this.booking});
}

final class CancelBookingFailure extends BookingState {
  final String message;

  const CancelBookingFailure({required this.message});
}

final class CancelBookingLoading extends BookingState {}

final class RescheduleBookingSuccess extends BookingState {
  final CreateBookingEntity booking;

  const RescheduleBookingSuccess({required this.booking});
}

final class RescheduleBookingFailure extends BookingState {
  final String message;

  const RescheduleBookingFailure({required this.message});
}

final class RescheduleBookingLoading extends BookingState {}
