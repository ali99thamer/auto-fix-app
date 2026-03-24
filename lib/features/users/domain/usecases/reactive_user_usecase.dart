import 'package:dartz/dartz.dart';

import '../../../../../core/errors/failure.dart';
import '../repositories/user_repository.dart';

class ReActiveUserUseCase {
  final UserRepository userRepository;
  const ReActiveUserUseCase({required this.userRepository});
  Future<Either<Failure, Unit>> call({required String email}) {
    return userRepository.reactiveUser(email: email);
  }
}
