import '../../../core/domain/usecase/use_case.dart';
import '../../repository/user/user_repository.dart';

class IsLoggedInUseCase implements UseCase<String?, void> {
  final UserRepository _userRepository;

  IsLoggedInUseCase(this._userRepository);

 @override
  Future<String?> call({required void params}) async {
    return await _userRepository.authToken;
  }
}
