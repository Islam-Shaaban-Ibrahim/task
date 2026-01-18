import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/core/domain/entities/user_entity.dart';
import 'package:task/core/utils/theming/app_colors.dart';
import 'package:task/core/utils/helper_methods.dart';
import 'package:task/core/presentation/widgets/error_indicator.dart';
import 'package:task/core/presentation/widgets/loading_indicator.dart';
import 'package:task/features/home/presentation/cubit/home_cubit.dart';
import 'package:task/features/home/presentation/cubit/home_state.dart';
import 'package:task/features/home/presentation/widgets/reports_widget.dart';
import 'package:task/features/home/presentation/widgets/stats_widget.dart';

class AdminAndManagerWidget extends StatelessWidget {
  const AdminAndManagerWidget({super.key, required this.user});
  final UserEntity user;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) => current.isGetUsers,
      builder: (context, state) {
        switch (state) {
          case GetUsersLoading():
            return LoadingIndicator();
          case GetUsersSuccess():
            return _Body(user);
          case GetUsersError():
            return SizedBox(
              height: 150,
              child: Center(
                child: ErrorIndicator(
                  message: state.message,
                  onPressed: () => context.read<HomeCubit>().getUsers(),
                ),
              ),
            );
          default:
            return SizedBox.shrink();
        }
      },
    );
  }
}

class _Body extends StatelessWidget {
  const _Body(this.user);
  final UserEntity user;

  @override
  Widget build(BuildContext context) {
    final homeCubit = context.watch<HomeCubit>();
    return BlocListener<HomeCubit, HomeState>(
      listenWhen: (previous, current) =>
          current.isBanUser || current.isDeleteUser,
      listener: (context, state) {
        final cubit = context.read<HomeCubit>();
        if (state is BanSuccess) {
          cubit.updateUsersList(state.userId);
        }
        if (state is DeleteUserSuccess) {
          cubit.updateUsersList(state.userId, true);
        }
        if (state is BanError) {
          showSnackBar(state.message, context);
        }
        if (state is DeleteUserError) {
          showSnackBar(state.message, context);
        }
      },
      child: AbsorbPointer(
        absorbing:
            homeCubit.state is BanLoading ||
            homeCubit.state is DeleteUserLoading,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Users ', style: Theme.of(context).textTheme.titleLarge),
                Column(
                  children: homeCubit.users
                      .map(
                        (e) => Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ListTile(
                            tileColor: ColorsManager.greyColor.withAlpha(30),
                            title: Text(e.name),
                            subtitle: Text(e.email),
                            trailing: SizedBox(
                              width: 150,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  TextButton(
                                    child: Text(e.isBanned ? 'Unban' : 'ban'),

                                    onPressed: () {
                                      if (checkControl(
                                        context,
                                        controller: user,
                                        member: e,
                                      )) {
                                        context
                                            .read<HomeCubit>()
                                            .toggleUserBanStatus(e.id);
                                      }
                                    },
                                  ),
                                  IconButton(
                                    icon: Icon(
                                      Icons.delete,
                                      color: ColorsManager.redColor,
                                    ),

                                    onPressed: () {
                                      if (checkControl(
                                        context,
                                        controller: user,
                                        member: e,
                                      )) {
                                        context.read<HomeCubit>().deleteUser(
                                          e.id,
                                        );
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
                const Divider(),
                StatsWidget(),
                if (user.role == Role.manager) ...[
                  const Divider(),
                  ReportsWidget(),
                ],
                const SizedBox(height: 40),
              ],
            ),

            if (homeCubit.state is BanLoading ||
                homeCubit.state is DeleteUserLoading)
              const LoadingIndicator(),
          ],
        ),
      ),
    );
  }

  bool checkControl(
    BuildContext context, {
    required UserEntity controller,
    required UserEntity member,
  }) {
    final controllerRole = controller.role;
    final memberRole = member.role;

    //manager
    if (controllerRole == Role.manager && memberRole != Role.manager) {
      return true;
    } else if (controllerRole == Role.manager && memberRole == Role.manager) {
      if (controller.id == member.id) {
        showSnackBar("Can't ban or delete Yourself", context);
        return false;
      } else {
        showSnackBar("Can't ban or delete other manager", context);
        return false;
      }
    }
    //admin
    if (controllerRole == Role.admin &&
        memberRole != Role.admin &&
        memberRole != Role.manager) {
      return true;
    } else if (controllerRole == Role.admin && memberRole == Role.manager) {
      showSnackBar("Can't ban or delete manager", context);
      return false;
    } else if (controllerRole == Role.admin && memberRole == Role.admin) {
      if (controller.id == member.id) {
        showSnackBar("Can't ban or delete Yourself", context);
        return false;
      } else {
        showSnackBar("Can't ban or delete other admin", context);
        return false;
      }
    }
    return false;
  }
}
