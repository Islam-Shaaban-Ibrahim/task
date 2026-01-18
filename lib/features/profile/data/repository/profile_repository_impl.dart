import 'package:injectable/injectable.dart';
import 'package:task/core/result.dart';
import 'package:task/core/utils/helper_methods.dart';
import 'package:task/features/auth/data/models/user_model.dart';
import 'package:task/features/auth/domain/entities/user_entity.dart';
import 'package:task/features/profile/data/data_source/profile_data_source.dart';
import 'package:task/features/profile/domain/repository/profile_repository.dart';

@LazySingleton(as: ProfileRepository)
class ProfileRepositoryImpl extends ProfileRepository {
  final ProfileDataSource _profileDataSource;
  ProfileRepositoryImpl(this._profileDataSource);
  @override
  Future<Result<UserEntity>> getProfile() async {
    try {
      final response = await _profileDataSource.getProfile();
      return Result.success(response.toEntity);
    } catch (e) {
      return Result.failure(mapException(e));
    }
  }
}
