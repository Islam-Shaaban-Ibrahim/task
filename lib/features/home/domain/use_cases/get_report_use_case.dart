import 'package:injectable/injectable.dart';
import 'package:task/core/utils/result.dart';
import 'package:task/features/home/domain/entities/report_entity.dart';
import 'package:task/features/home/domain/repository/home_repository.dart';

@singleton
class GetReportUseCase {
  final HomeRepository repository;
  const GetReportUseCase(this.repository);
  Future<Result<ReportEntity>> call() {
    return repository.getReport();
  }
}
