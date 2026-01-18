import 'package:flutter/material.dart';
import 'package:task/core/router/app_router.dart';
import 'package:task/core/theming/app_colors.dart';
import 'package:task/features/auth/domain/entities/user_entity.dart';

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
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome, ${user.name}',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 12),
                      Text('Name: ${user.name}'),
                      Text('Email: ${user.email}'),
                      Text('Role: ${user.role.name.toUpperCase()}'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
