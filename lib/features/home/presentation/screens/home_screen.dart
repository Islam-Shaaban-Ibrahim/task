import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/core/utils/di/service_locator.dart';
import 'package:task/core/utils/router/app_router.dart';
import 'package:task/core/utils/theming/app_colors.dart';
import 'package:task/core/domain/entities/user_entity.dart';
import 'package:task/features/home/presentation/cubit/home_cubit.dart';
import 'package:task/features/home/presentation/widgets/admin_and_manager_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.user});
  final UserEntity user;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Welcome,  ${user.name.toUpperCase()}',
          style: style.titleSmall,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person, color: ColorsManager.whiteColor),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.profile);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: double.infinity,
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      spacing: 15,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Welcome, ${user.name}', style: style.titleLarge),

                        Text('Name: ${user.name}', style: style.titleMedium),
                        Text('Email: ${user.email}', style: style.titleMedium),
                        Text(
                          'Role: ${user.role.name.toUpperCase()}',
                          style: style.titleMedium,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (user.role == Role.admin || user.role == Role.manager) ...[
                const SizedBox(height: 40),
                BlocProvider(
                  create: (context) => serviceLocator<HomeCubit>()..getUsers(),
                  child: AdminAndManagerWidget(user: user),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
