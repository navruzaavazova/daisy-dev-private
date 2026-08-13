import 'package:network/network.dart';
import 'package:reports/reports.dart';

class ReportsOverviewRepositoryImpl implements ReportsOverviewRepository {
  const ReportsOverviewRepositoryImpl({
    required ReportsOverviewRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  final ReportsOverviewRemoteDataSource _remoteDataSource;

  @override
  Future<ReportsOverviewModel> getOverview(
    ReportsOverviewParams params,
  ) async {
    final result = await _remoteDataSource.getOverview(
      ReportsOverviewRequestDto(
        period: params.period.name,
      ),
    );

    final data = result.data;

    // Именно [ParseFailure], а не голый Exception: `UseCase.convertError`
    // конвертирует только Failure, всё остальное перебрасывает наружу — и тогда
    // блок не дошёл бы до состояния ошибки, а экран навсегда завис бы в
    // шиммере. Ответ «200 без data» — это сломанный контракт, ровно тот же
    // случай, что и неразобранный JSON.
    if (data == null) {
      throw const ParseFailure();
    }

    return data.toEntity();
  }
}
