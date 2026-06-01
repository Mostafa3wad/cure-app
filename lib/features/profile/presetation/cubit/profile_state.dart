part of 'profile_cubit.dart';

class ProfileState {}

class ProfileInitial extends ProfileState {}

class ProfileLoadingState extends ProfileState {}

class ProfileUpdateState extends ProfileState {
  final bool isLoading;
  final String? errorMessage;
  final String? successMessage;
  ProfileUpdateState({
    required this.isLoading,
    this.successMessage,
    this.errorMessage,
  });

  ProfileUpdateState copyWith({
    bool? isLoading,
    String? errorMessage,
    String? successMessage,
  }) {
    return ProfileUpdateState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      successMessage: successMessage ?? this.successMessage,
    );
  }
}

class GetNotificationsSettingsState extends ProfileState {
  final bool isLoading;
  final String? errorMessage;
  final String? successMessage;
  GetNotificationsSettingsState({
    required this.isLoading,
    this.errorMessage,
    this.successMessage,
  });

  GetNotificationsSettingsState copyWith({
    bool? isLoading,
    String? errorMessage,
    String? successMessage,
  }) {
    return GetNotificationsSettingsState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      successMessage: successMessage ?? this.successMessage,
    );
  }
}

class ToggleNotificationsState extends ProfileState {
  final bool isLoading;
  final String? successMessage;
  final String? errorMessage;
  ToggleNotificationsState({
    required this.isLoading,
    this.successMessage,
    this.errorMessage,
  });

  ToggleNotificationsState copyWith({
    bool? isLoading,
    String? successMessage,
    String? errorMessage,
  }) {
    return ToggleNotificationsState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      successMessage: successMessage ?? this.successMessage,
    );
  }
}

class GetPolicyState extends ProfileState {
  final bool isLoading;
  final String? errorMessage;
  final List<PolicyEntity>? data;
  GetPolicyState({required this.isLoading, this.errorMessage, this.data});

  GetPolicyState copyWith({
    bool? isLoading,
    String? errorMessage,
    List<PolicyEntity>? data,
  }) {
    return GetPolicyState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      data: data ?? this.data,
    );
  }
}

class GetFaqsState extends ProfileState {
  final bool isLoading;
  final String? errorMessage;
  final List<FaqsEntity>? data;
  GetFaqsState({required this.isLoading, this.errorMessage, this.data});

  GetFaqsState copyWith({
    bool? isLoading,
    String? errorMessage,
    List<FaqsEntity>? data,
  }) {
    return GetFaqsState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      data: data ?? this.data,
    );
  }
}
