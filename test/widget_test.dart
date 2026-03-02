// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:user_admin/main.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb_auth;
import 'package:user_admin/features/auth/data/repositories/auth_repository_impl.dart';

void main() {
  testWidgets('App builds', (WidgetTester tester) async {
    final repo = AuthRepositoryImpl(fb_auth.FirebaseAuth.instance);
    await tester.pumpWidget(MyApp(repo));
    // basic smoke: ensure app widget tree exists
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
