import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '/backend/backend.dart';
import 'package:stream_transform/stream_transform.dart';
import 'firebase_auth_manager.dart';

export 'firebase_auth_manager.dart';

final _authManager = FirebaseAuthManager();
FirebaseAuthManager get authManager => _authManager;

String get currentUserEmail =>
    currentUserDocument?.email ?? currentUser?.email ?? '';

String get currentUserUid => currentUser?.uid ?? '';

String get currentUserDisplayName =>
    currentUserDocument?.displayName ?? currentUser?.displayName ?? '';

String get currentEditorIdentity {
  final displayName = currentUserDisplayName.trim();
  if (displayName.isNotEmpty) {
    return displayName;
  }

  final email = currentUserEmail.trim();
  if (email.isNotEmpty) {
    return email;
  }

  return currentUserUid;
}

String get currentAdminBadgeLabel {
  final displayName = currentUserDisplayName.trim();
  if (displayName.isNotEmpty) {
    return displayName;
  }

  return currentUserEmail.trim();
}

String formatEditorLabel(String rawValue) {
  final value = rawValue.trim();
  if (value.isEmpty) {
    return 'Sem editor identificado';
  }

  final displayName = currentUserDisplayName.trim();
  if (displayName.isNotEmpty &&
      value.toLowerCase() == currentUserEmail.trim().toLowerCase()) {
    return displayName;
  }

  return value;
}

String get currentUserPhoto =>
    currentUserDocument?.photoUrl ?? currentUser?.photoUrl ?? '';

String get currentPhoneNumber =>
    currentUserDocument?.phoneNumber ?? currentUser?.phoneNumber ?? '';

const _adminEmails = <String>{};

String _normalizeAdminEmail(String email) => email.trim().toLowerCase();

bool isAuthorizedAdminEmail(String? email) =>
    email != null && _adminEmails.contains(_normalizeAdminEmail(email));

bool get currentUserIsAdmin =>
    isAuthorizedAdminEmail(currentUserEmail) ||
    (currentUserDocument?.clickPermission ?? false);

String get currentJwtToken => _currentJwtToken ?? '';

bool get currentUserEmailVerified => currentUser?.emailVerified ?? false;

/// Create a Stream that listens to the current user's JWT Token, since Firebase
/// generates a new token every hour.
String? _currentJwtToken;
Stream<dynamic>? _jwtTokenStream;
Stream<dynamic> get jwtTokenStream => _jwtTokenStream ??= FirebaseAuth.instance
    .idTokenChanges()
    .map((user) async => _currentJwtToken = await user?.getIdToken())
    .asBroadcastStream();

DocumentReference? get currentUserReference =>
    loggedIn ? UsersRecord.collection.doc(currentUser!.uid) : null;

UsersRecord? currentUserDocument;
Stream<UsersRecord?>? _authenticatedUserStream;
Stream<UsersRecord?> get authenticatedUserStream =>
    _authenticatedUserStream ??= FirebaseAuth.instance
        .authStateChanges()
        .map<String>((user) => user?.uid ?? '')
        .switchMap(
          (uid) => uid.isEmpty
              ? Stream.value(null)
              : UsersRecord.getDocument(UsersRecord.collection.doc(uid))
                  .handleError((_) {}),
        )
        .map((user) {
      currentUserDocument = user;

      return currentUserDocument;
    }).asBroadcastStream();

class AuthUserStreamWidget extends StatelessWidget {
  const AuthUserStreamWidget({super.key, required this.builder});

  final WidgetBuilder builder;

  @override
  Widget build(BuildContext context) => StreamBuilder(
        stream: authenticatedUserStream,
        builder: (context, _) => builder(context),
      );
}
