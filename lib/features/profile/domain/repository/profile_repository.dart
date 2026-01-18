import 'package:task/core/utils/result.dart';
import 'package:task/core/domain/entities/user_entity.dart';

abstract class ProfileRepository {
  Future<Result<UserEntity>> getProfile();
}
