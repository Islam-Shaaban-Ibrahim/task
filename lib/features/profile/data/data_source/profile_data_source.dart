import 'package:task/core/data/models/user_model.dart';

abstract class ProfileDataSource {
  Future<UserModel> getProfile();
}
