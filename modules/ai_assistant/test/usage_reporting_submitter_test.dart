import 'package:ai_assistant/ai_assistant.dart';
import 'package:flow_engine/features/relax/relax_flow_data.dart';
import 'package:flow_engine/submission/flow_submitter.dart';
import 'package:flutter_test/flutter_test.dart';

class _RecordingRepository implements AiUsageRepository {
  _RecordingRepository({this.throwOnReport = false});

  final bool throwOnReport;
  final List<ReportAiUsageParams> reports = [];

  @override
  Future<AiUsageModel> getUsage() async => _usage;

  @override
  Future<AiUsageModel> reportUsage(ReportAiUsageParams params) async {
    if (throwOnReport) {
      throw Exception('backend down');
    }
    reports.add(params);
    return _usage;
  }

  static const _usage = AiUsageModel(
    used: 1,
    limit: 5,
    allowed: true,
    isPro: false,
  );
}

class _FakeInnerSubmitter implements FlowSubmitter<RelaxData> {
  _FakeInnerSubmitter({this.error});

  final Object? error;
  int calls = 0;

  @override
  Future<RelaxData> submit(RelaxData data) async {
    calls++;
    final error = this.error;
    if (error != null) throw error;
    return data;
  }
}

void main() {
  const data = RelaxData(title: 'Reading');

  UsageReportingSubmitter<RelaxData> buildSubmitter({
    required _FakeInnerSubmitter inner,
    required _RecordingRepository repository,
  }) =>
      UsageReportingSubmitter<RelaxData>(
        inner: inner,
        report: ReportAiUsageUseCase(repository: repository),
        category: 'relax',
      );

  group('UsageReportingSubmitter', () {
    test('reports exactly once on success and returns inner result', () async {
      final inner = _FakeInnerSubmitter();
      final repository = _RecordingRepository();
      final submitter = buildSubmitter(inner: inner, repository: repository);

      final result = await submitter.submit(data);
      // Даём fire-and-forget репорту завершиться.
      await Future<void>.delayed(Duration.zero);

      expect(result, data);
      expect(repository.reports, hasLength(1));
      expect(repository.reports.single.category, 'relax');
      expect(repository.reports.single.eventId, isNotEmpty);
    });

    test('retry submit does not double-report', () async {
      final inner = _FakeInnerSubmitter();
      final repository = _RecordingRepository();
      final submitter = buildSubmitter(inner: inner, repository: repository);

      await submitter.submit(data);
      await submitter.submit(data);
      await Future<void>.delayed(Duration.zero);

      expect(inner.calls, 2);
      expect(repository.reports, hasLength(1));
    });

    test('failed submit reports nothing and rethrows', () async {
      final inner = _FakeInnerSubmitter(error: Exception('submit failed'));
      final repository = _RecordingRepository();
      final submitter = buildSubmitter(inner: inner, repository: repository);

      await expectLater(submitter.submit(data), throwsException);
      await Future<void>.delayed(Duration.zero);

      expect(repository.reports, isEmpty);
    });

    test('report failure is swallowed — submit still succeeds', () async {
      final inner = _FakeInnerSubmitter();
      final repository = _RecordingRepository(throwOnReport: true);
      final submitter = buildSubmitter(inner: inner, repository: repository);

      final result = await submitter.submit(data);
      await Future<void>.delayed(Duration.zero);

      expect(result, data);
    });
  });
}
