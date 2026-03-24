import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/auth/domain/entity/user_info.dart';
import 'package:car_fix_app/features/users/domain/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class UpdateUserUseCase {
  final UserRepository userRepository;
  const UpdateUserUseCase({required this.userRepository});
  Future<Either<Failure, User>> call({required User user}) async {
    return await userRepository.updateMyInfo(user: user);
  }
}
