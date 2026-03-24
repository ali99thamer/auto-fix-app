import 'package:car_fix_app/features/users/domain/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../../../auth/domain/entity/user_info.dart';

class GetMyInfoUseCase {
  final UserRepository userRepository;
  const GetMyInfoUseCase({required this.userRepository});
  Future<Either<Failure, User>> call() {
    return userRepository.getMyInfo();
  }
}
