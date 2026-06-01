import 'package:cure_app/core/network/api_response.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  Future<ApiResponse> call(String name, String email, String phoneNumber) =>
      repository.register(name, email, phoneNumber);
}
