import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:stream_transform/stream_transform.dart';

import '/backend/backend.dart';
import 'firebase_auth_manager.dart';

export 'firebase_auth_manager.dart';

final FirebaseAuthManager _authManager = FirebaseAuthManager();
FirebaseAuthManager get authManager => _authManager;

String get currentUserEmail =>
    currentUserDocument?.email ?? currentUser?.email ?? '';

String get currentUserUid => currentUser?.uid ?? '';

String get currentUserDisplayName =>
    currentUserDocument?.displayName ?? currentUser?.displayName ?? '';

String get currentUserPhoto =>
    currentUserDocument?.photoUrl ?? currentUser?.photoUrl ?? '';

String get currentPhoneNumber =>
    currentUserDocument?.phoneNumber ?? currentUser?.phoneNumber ?? '';

String get currentJwtToken => _currentJwtToken ?? '';

bool get currentUserEmailVerified => currentUser?.emailVerified ?? false;

/// Create a Stream that listens to the current user's JWT Token, since Firebase
/// generates a new token every hour.
String? _currentJwtToken;
final Stream<Future<String?>> jwtTokenStream = FirebaseAuth.instance
    .idTokenChanges()
    .map((User? user) async => _currentJwtToken = await user?.getIdToken())
    .asBroadcastStream();

DocumentReference? get currentUserReference =>
    loggedIn ? UsersRecord.collection.doc(currentUser!.uid) : null;

UsersRecord? currentUserDocument;
final Stream<UsersRecord?> authenticatedUserStream = FirebaseAuth.instance
    .authStateChanges()
    .map<String>((User? user) => user?.uid ?? '')
    .switchMap(
      (String uid) => uid.isEmpty
          ? Stream.value(null)
          : UsersRecord.getDocument(UsersRecord.collection.doc(uid))
              .handleError((_) {}),
    )
    .map((UsersRecord? user) => currentUserDocument = user)
    .asBroadcastStream();

class AuthUserStreamWidget extends StatelessWidget {
  const AuthUserStreamWidget({super.key, required this.builder});

  final WidgetBuilder builder;

  @override
  Widget build(BuildContext context) => StreamBuilder(
        stream: authenticatedUserStream,
        builder: (BuildContext context, _) => builder(context),
      );
}

List<ReadReferencesRecord> currentReadReferences =[];

Future<void> setCurrentReadReferences() async {
  currentReadReferences.clear();
  currentReadReferences = await queryReadReferencesRecordOnce(
    parent: currentUserDocument!.reference,
    queryBuilder: (ReadReferencesRecord) => ReadReferencesRecord
        .orderBy('xCoord'),
  );
}