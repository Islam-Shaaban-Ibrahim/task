import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/core/di/service_locator.dart';
import 'package:task/core/router/app_router.dart';
import 'package:task/core/storage/secure_storage.dart';
import 'package:task/core/theming/app_colors.dart';
import 'package:task/core/utils/helper_methods.dart';
import 'package:task/core/widgets/custom_button.dart';
import 'package:task/core/widgets/error_indicator.dart';
import 'package:task/core/widgets/loading_indicator.dart';
import 'package:task/features/auth/domain/entities/user_entity.dart';
import 'package:task/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:task/features/auth/presentation/cubit/auth_states.dart';
import 'package:task/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:task/features/profile/presentation/cubit/profile_state.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile', style: style.titleSmall),
        centerTitle: true,
        elevation: 0,
      ),
      body: BlocProvider(
        create: (context) => serviceLocator<ProfileCubit>()..getProfile(),
        child: Builder(
          builder: (context) {
            return BlocBuilder<ProfileCubit, ProfileState>(
              builder: (context, state) {
                switch (state) {
                  case ProfileLoading():
                    return LoadingIndicator();
                  case ProfileSuccess():
                    return _Body(user: state.user);
                  case ProfileError():
                    return ErrorIndicator(
                      message: state.error,
                      onPressed: () =>
                          context.read<ProfileCubit>().getProfile(),
                    );
                  default:
                    return SizedBox.shrink();
                }
              },
            );
          },
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({super.key, required this.user});
  final UserEntity user;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 60,
            backgroundColor: ColorsManager.greyColor,
            child: Icon(
              Icons.person,
              size: 70,
              color: ColorsManager.whiteColor,
            ),
          ),
          const SizedBox(height: 30),

          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  _buildInfoRow('Name', user.name),
                  const Divider(height: 30),
                  _buildInfoRow('Email', user.email),
                  const Divider(height: 30),
                  _buildInfoRow('Role', user.role.name.toUpperCase()),
                ],
              ),
            ),
          ),

          const SizedBox(height: 50),

          BlocConsumer<AuthCubit, AuthStates>(
            listenWhen: (previous, current) => current.isAuth,
            buildWhen: (previous, current) => current.isAuth,
            listener: (context, state) {
              if (state is LogoutSuccess) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoutes.login,
                  (route) => false,
                );
              }
              if (state is AuthError) {
                showSnackBar(state.message, context);
              }
            },
            builder: (context, state) {
              return CustomButton(
                isLoading: state is AuthLoading,
                title: 'Logout',
                onPressed: () {
                  context.read<AuthCubit>().logout();
                },
              );
            },
          ),

          const Spacer(),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade700,
          ),
        ),
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
