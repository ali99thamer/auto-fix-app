import 'package:car_fix_app/features/auth/domain/entity/user_info.dart';
import 'package:car_fix_app/features/users/domain/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';

class UpdateProfilePhotoUseCase {
  final UserRepository userRepository;
  const UpdateProfilePhotoUseCase({required this.userRepository});
  Future<Either<Failure, User>> call({required String imagePath}) {
    return userRepository.updateMyPhoto(imagePath: imagePath);
  }
}
