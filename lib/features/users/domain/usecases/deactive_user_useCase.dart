import 'package:dartz/dartz.dart';

import '../../../../../core/errors/failure.dart';
import '../repositories/user_repository.dart';

class DeActiveUserUseCase {
  final UserRepository userRepository;
  const DeActiveUserUseCase({required this.userRepository});
  Future<Either<Failure, Unit>> call({required String email}) {
    return userRepository.deActiveUser(email: email);
  }
}
