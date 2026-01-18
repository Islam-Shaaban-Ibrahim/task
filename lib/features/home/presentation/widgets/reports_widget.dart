import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/core/presentation/widgets/error_indicator.dart';
import 'package:task/core/presentation/widgets/loading_indicator.dart';
import 'package:task/core/utils/theming/app_colors.dart';
import 'package:task/features/home/domain/entities/report_entity.dart';
import 'package:task/features/home/presentation/cubit/home_cubit.dart';
import 'package:task/features/home/presentation/cubit/home_state.dart';

class ReportsWidget extends StatefulWidget {
  const ReportsWidget({super.key});

  @override
  State<ReportsWidget> createState() => _ReportsWidgetState();
}

class _ReportsWidgetState extends State<ReportsWidget> {
  late final HomeCubit _homeCubit;
  @override
  void initState() {
    super.initState();
    _homeCubit = context.read<HomeCubit>()..getReport();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) => current.isGetReport,
      builder: (context, state) {
        switch (state) {
          case GetReportLoading():
            return LoadingIndicator();
          case GetReportSuccess():
            return _Body(reports: state.report);
          case GetReportError():
            return SizedBox(
              height: 150,
              child: Center(
                child: ErrorIndicator(
                  message: state.message,
                  onPressed: () => _homeCubit.getReport(),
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
  const _Body({required this.reports});
  final ReportEntity reports;
  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme;
    return Card(
      margin: const EdgeInsets.all(5),
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('Reports', style: style.titleLarge),
                const Spacer(),
                IconButton(
                  icon: const Icon(
                    Icons.refresh,
                    color: ColorsManager.primaryColor,
                  ),
                  onPressed: () => context.read<HomeCubit>().getReport(),
                ),
              ],
            ),
            const SizedBox(height: 20),

            _buildStatItem(
              label: 'Total Users',
              value: '${reports.totalUsers}',

              color: Colors.blue,
            ),
            _buildStatItem(
              label: 'Active Users',
              value: '${reports.activeUsers}',

              color: Colors.green,
            ),
            _buildStatItem(
              label: 'Banned Users',
              value: '${reports.bannedUsers}',

              color: Colors.red,
            ),
            _buildStatItem(
              label: 'New Users (Last 7 Days)',
              value: '${reports.newUsersLast7Days}',

              color: Colors.purple,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem({
    required String label,
    required String value,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.all(2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Title
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade800,
            ),
          ),

          // Number (highlighted in color)
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
