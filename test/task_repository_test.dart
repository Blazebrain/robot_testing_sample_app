import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mocktail/mocktail.dart';
import 'package:sample_app/task_repository.dart';

class _MockClient extends Mock implements http.Client {}

void main() {
  setUpAll(() {
    registerFallbackValue(Uri.parse('https://example.com'));
  });

  group('HttpTaskRepository', () {
    late _MockClient client;
    late HttpTaskRepository repo;

    setUp(() {
      client = _MockClient();
      repo = HttpTaskRepository(client: client);
    });

    test('fetchTasks returns list on 200', () async {
      when(() => client.get(any())).thenAnswer((_) async => http.Response(jsonEncode([
            {'id': '1', 'title': 'Hello', 'done': false}
          ]), 200));

      final out = await repo.fetchTasks();
      expect(out, isNotEmpty);
      expect(out.first.title, 'Hello');
    });

    test('addTask throws on non-201', () async {
      when(() => client.post(any(), headers: any(named: 'headers'), body: any(named: 'body')))
          .thenAnswer((_) async => http.Response('nope', 400));
      expect(() => repo.addTask('x'), throwsA(isA<Exception>()));
    });
  });
}
