import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:task/features/profile/domain/use_cases/get_profile_use_case.dart';
import 'package:task/features/profile/presentation/cubit/profile_state.dart';

@injectable
class ProfileCubit extends Cubit<ProfileState> {
  final GetProfileUseCase getProfileUseCase;
  ProfileCubit(this.getProfileUseCase) : super(ProfileInitial());

  Future<void> getProfile() async {
    emit(ProfileLoading());
    final result = await getProfileUseCase.call();
    result.when(
      (message) => emit(ProfileError(message)),
      (user) => emit(ProfileSuccess(user)),
    );
  }
}
