import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:network/network.dart';

Response<dynamic> _response(String method, String path) => Response<dynamic>(
      requestOptions: RequestOptions(path: path, method: method),
      statusCode: 200,
    );

void main() {
  group('MutationInterceptor', () {
    late MutationSignal signal;
    late MutationInterceptor interceptor;
    late List<String> notified;
    late StreamSubscription<String> subscription;

    setUp(() {
      signal = MutationSignal();
      interceptor = MutationInterceptor(signal: signal);
      notified = <String>[];
      subscription = signal.stream.listen(notified.add);
    });

    tearDown(() async {
      await subscription.cancel();
      await signal.dispose();
    });

    /// Broadcast delivery is async; let the microtask queue drain.
    Future<void> settle() => Future<void>.delayed(Duration.zero);

    Future<void> send(String method, String path) async {
      interceptor.onResponse(
        _response(method, path),
        ResponseInterceptorHandler(),
      );
      await settle();
    }

    test('announces writes to domain records', () async {
      await send('POST', '/api/v1/tasks/');
      await send('PATCH', '/api/v1/events/42/');
      await send('DELETE', '/api/v1/relationships/interaction-logs/3/');

      expect(notified, [
        '/api/v1/tasks/',
        '/api/v1/events/42/',
        '/api/v1/relationships/interaction-logs/3/',
      ]);
    });

    test('catches backend-side voice/text writes that bypass repositories',
        () async {
      // The whole reason this is an HTTP interceptor and not a repository hook.
      await send('POST', '/api/v1/assistant/voice-crud/');
      await send('POST', '/api/v1/assistant/text-crud/');

      expect(notified.length, 2);
    });

    test('ignores reads', () async {
      await send('GET', '/api/v1/tasks/');
      await send('GET', '/api/v1/events/?ordering=start_time');

      expect(notified, isEmpty);
    });

    test('ignores auth traffic', () async {
      // Regression guard: the app POSTs these on every launch. Treating them as
      // mutations would re-project (and, with a key set, re-summarise) on boot.
      await send('POST', '/api/v1/accounts/token/verify/');
      await send('POST', '/api/v1/accounts/token/refresh/');

      expect(notified, isEmpty);
    });

    test('is case-insensitive about the verb', () async {
      await send('post', '/api/v1/tasks/');

      expect(notified, hasLength(1));
    });

    test('notifying a disposed signal does not throw', () async {
      await signal.dispose();

      // Reporting a write must never be able to fail the write.
      expect(() => signal.notify('/api/v1/tasks/'), returnsNormally);
    });
  });
}
