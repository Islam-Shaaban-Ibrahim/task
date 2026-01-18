import 'package:task/features/auth/data/models/user_model.dart';

abstract class ProfileDataSource {
  Future<UserModel> getProfile();
}
