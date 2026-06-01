import 'package:cure_app/core/network/api_response.dart';
import 'package:cure_app/features/auth/domain/repositories/auth_repository.dart';

class GoogleSignInUsecase {
  AuthRepository authRepository;
  GoogleSignInUsecase(this.authRepository);

  Future<ApiResponse> call() => authRepository.signInWithGoogle();
}
