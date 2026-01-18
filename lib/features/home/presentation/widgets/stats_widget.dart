import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/core/utils/theming/app_colors.dart';
import 'package:task/core/presentation/widgets/error_indicator.dart';
import 'package:task/core/presentation/widgets/loading_indicator.dart';
import 'package:task/features/home/presentation/cubit/home_cubit.dart';
import 'package:task/features/home/presentation/cubit/home_state.dart';

class StatsWidget extends StatefulWidget {
  const StatsWidget({super.key});

  @override
  State<StatsWidget> createState() => _StatsWidgetState();
}

class _StatsWidgetState extends State<StatsWidget> {
  late final HomeCubit _homeCubit;
  @override
  void initState() {
    super.initState();
    _homeCubit = context.read<HomeCubit>()..getStats();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) => current.isGetStats,
      builder: (context, state) {
        switch (state) {
          case GetStatsLoading():
            return LoadingIndicator();
          case GetStatsSuccess():
            return _buildStats(state.stats, context);
          case GetStatsError():
            return SizedBox(
              height: 150,
              child: Center(
                child: ErrorIndicator(
                  message: state.message,
                  onPressed: () => _homeCubit.getStats(),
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

Widget _buildStats(Map<String, dynamic> stats, BuildContext context) {
  final style = Theme.of(context).textTheme;
  if (stats.isEmpty) {
    return Center(
      child: Text('No statistics available', style: style.titleLarge),
    );
  }

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            Text('Statistics', style: style.titleLarge),
            const Spacer(),
            IconButton(
              icon: const Icon(
                Icons.refresh,
                color: ColorsManager.primaryColor,
              ),
              onPressed: () => context.read<HomeCubit>().getStats(),
            ),
          ],
        ),
      ),
      const SizedBox(height: 8),
      Card(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: stats.entries.length,
          separatorBuilder: (context, index) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final entry = stats.entries.elementAt(index);
            final String key = entry.key.replaceAll('_', ' ');
            final String value = entry.value.toString();

            return ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 8,
              ),
              title: Text(key, style: style.titleMedium),
              trailing: Text(
                value,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: ColorsManager.primaryColor,
                ),
              ),
            );
          },
        ),
      ),
      const SizedBox(height: 20),
    ],
  );
}
