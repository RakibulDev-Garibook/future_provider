import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:future_provider_practice/core/api_client.dart';
import 'package:future_provider_practice/feature/provider/providers.dart';
import 'package:future_provider_practice/main.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  testWidgets('Home displays users and tapping a user opens Details', (
    WidgetTester tester,
  ) async {
    final mockHttp = MockClient((request) async {
      if (request.url.path == '/users') {
        final users = List.generate(
          20,
          (i) => {
            'id': i + 1,
            'firstName': 'User',
            'lastName': '${i + 1}',
            'username': 'user${i + 1}',
            'email': 'user${i + 1}@example.com',
            'phone': '123-456',
            'age': 25,
            'gender': 'female',
            'image': '',
            'role': 'user',
            'company': {'name': 'Acme', 'title': 'Engineer'},
            'address': {'city': 'Dhaka', 'country': 'Bangladesh'},
          },
        );
        return http.Response(jsonEncode({'users': users}), 200);
      }
      return http.Response(
        jsonEncode({
          'id': 1,
          'firstName': 'User',
          'lastName': '1',
          'username': 'user1',
          'email': 'user1@example.com',
          'phone': '123-456',
          'age': 25,
          'gender': 'female',
          'image': '',
          'role': 'user',
          'company': {'name': 'Acme', 'title': 'Engineer'},
          'address': {'city': 'Dhaka', 'country': 'Bangladesh'},
        }),
        200,
      );
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dummyApiClientProvider.overrideWithValue(
            DummyApiClient(httpClient: mockHttp),
          ),
        ],
        child: const FutureProviderPracticeApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Users'), findsOneWidget);
    expect(find.text('User 1'), findsOneWidget);

    await tester.tap(find.text('User 1'));
    await tester.pumpAndSettle();

    expect(find.text('Engineer at Acme'), findsOneWidget);
    expect(find.text('Dhaka, Bangladesh'), findsOneWidget);
  });
}
