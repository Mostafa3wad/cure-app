import 'package:cure_app/core/network/api_response.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<ApiResponse> call(String phoneNumber) => repository.login(phoneNumber);
}
