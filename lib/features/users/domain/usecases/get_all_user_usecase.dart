import 'package:dartz/dartz.dart';

import '../../../../../core/errors/failure.dart';
import '../../../auth/domain/entity/user_info.dart';
import '../repositories/user_repository.dart';

class GetAllUserUseCase {
  final UserRepository userRepository;
  const GetAllUserUseCase({required this.userRepository});
  Future<Either<Failure, List<User>>> call({
    required int page,
    required int limit,
  }) {
    return userRepository.getAllUsers(page: page, limit: limit);
  }
}
