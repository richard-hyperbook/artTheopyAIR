//import 'dart:js_interop';

//import 'dart:js_interop';

// import 'dart:js_interop';

import 'package:flutter/material.dart';
import 'package:appwrite/appwrite.dart';
import 'package:appwrite/models.dart' as models;
import 'dart:math';
import 'package:date_format/date_format.dart';
import '/flutter_flow/custom_functions.dart' as functions;

import 'app_state.dart';
import 'custom_code/widgets/get_hyperbooks.dart';
import 'custom_code/widgets/permissions.dart';

import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';
import 'dart:io';
import 'package:intl/intl.dart';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import '../custom_code/widgets/toast.dart';
import 'flutter_flow/flutter_flow_theme.dart';
import '/custom_code/actions/index.dart' as actions;
import 'flutter_flow/flutter_flow_util.dart';
import 'flutter_flow/random_data_util.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import 'localDB.dart';
import '../hyperbook_display/hyperbook_display_widget.dart';
import 'dart:async';
// import 'dart:html' as html show window;
import 'package:flutter/foundation.dart' show kIsWeb;
// import 'package:web/web.dart';
import 'package:universal_html/html.dart' as html;

part 'appwrite_interface.g.dart';

const String _numericChars = '1234567890';
Random _numericRnd = Random();

String getRandomNumericString(int length) => String.fromCharCodes(
    Iterable.generate(
        length,
        (_) => _numericChars
            .codeUnitAt(_numericRnd.nextInt(_numericChars.length))));

/*
//localhost
const endpoint = 'http://localhost/v1';
const project = '67cd5b6e000fe41c331e';
const DocumentReference databaseRef = DocumentReference(
  path: '67cd5e2c0011a37a550c',
);
const DocumentReference hyperbooksRef = DocumentReference(
  path: '67d25aaf003d6b9507b6',
);
const DocumentReference connectedUsersRef = DocumentReference(
  path: '67d26456000deb78fa6a',
);
const DocumentReference chaptersRef = DocumentReference(
  path: '67d260ec0037564b2569',
);
const DocumentReference aaMilneUserRef = DocumentReference(
  path: '67cdf1e76e9881bd3a5c',
);


 */
//intelvid.co.uk

late Timer timer;
const endpoint = 'https://intelvid.co.uk/v1';
const project = '68872b090005e77a3f5e';
const devKey =
    'c23c3aa177d6e9d01411f35c293991f632fd9f6b90689f03bfa0c9ac2581dc5472d4672c0c573acd1219c712f21fd112d9fd5fd9c4a661e08d5738ee484ec662f7e68995662f3054720c728395700090f6fb4d4f5d5710c0364e0472db6ed29c3f2d2fa4864b366b17e8c69e6c78ebc8b3852883b656747c63d0c44772d25b05';
const imageFilenameHead = endpoint + '/storage/buckets';

final DocumentReference databaseRef = DocumentReference(
  path: '67e0e91c002b78b7cd15',
);
final DocumentReference hyperbooksRef = DocumentReference(
  path: '67d25aaf003d6b9507b6',
);
final DocumentReference connectedUsersRef = DocumentReference(
  path: '67d26456000deb78fa6a',
);
final DocumentReference chaptersRef = DocumentReference(
  path: '67d260ec0037564b2569',
);
final DocumentReference usersRef = DocumentReference(
  path: '67e2c962000f5a8055d0',
);
final DocumentReference aaMilneUserRef = DocumentReference(
  path: '67cdf1e76e9881bd3a5c',
);
final DocumentReference readReferencesRef = DocumentReference(
  path: '67ee381100135ad7a75c',
);
final DocumentReference backupStorageRef = DocumentReference(
  path: '680746de003983073d29',
);
final DocumentReference imageStorageRef = DocumentReference(
  path: '680cd737001f208054fb',
);
final DocumentReference constraintsRef = DocumentReference(
  path: 'constraints',
);

//Appwrite cloud
/*

const endpoint = 'https://fra.cloud.appwrite.io/v1';
const project = '67e0e82c002ec1de0dfd';
const devKey = '9ae3760bd9c25e8bbb4bf3321863ec7a46ec8505bda6ec53f80c81f7436936d2439ebf488028861b07dab97328bc4d35a4a6f1188f722217a2b54cfcacb2f84b67eff4820e256ab5e3961f2f929c160969646c9f1a427bcc75448036eae98e71f072246f48702d862ad82dd823300f70dd4c857706b9edc099ef0189a3caa197');
const imageFilenameHead = 'http's://fra.cloud.appwrite.io/v1/storage/buckets';

DocumentReference databaseRef = DocumentReference(
  path: '67e0e91c002b78b7cd15',
);
DocumentReference hyperbooksRef = DocumentReference(
  path: '67d25aaf003d6b9507b6',
);
DocumentReference connectedUsersRef = DocumentReference(
  path: '67d26456000deb78fa6a',
);
DocumentReference chaptersRef = DocumentReference(
  path: '67d260ec0037564b2569',
);
final DocumentReference usersRef = DocumentReference(
  path: '67e2c962000f5a8055d0',
);
DocumentReference aaMilneUserRef = DocumentReference(
  path: '67cdf1e76e9881bd3a5c',
);
final DocumentReference readReferencesRef = DocumentReference(
  path: '67ee381100135ad7a75c',
);
final DocumentReference backupStorageRef = DocumentReference(
  path: '680746de003983073d29',
);
final DocumentReference imageStorageRef = DocumentReference(
  path: '680cd737001f208054fb',
);
*/

LocalDB localDB = LocalDB();

UsersRecord? currentUser;
String currentUserDisplayName = '';
String currentUserEmail = '';
/*

bool hyperbookCacheValid = false;
bool coonectedUsersCacheValid = false;

List<CachedHyperbook> cachedHyperbookList = [];

// CachedHyperbook? currentCachedHyperbook;
int? currentCachedHyperbookIndex;
int? currentCachedChapterIndex;
int? currentCachedReadReferenceIndex;
int? currentCachedConnectedIndex;
List<ChaptersRecord> currentCachedChapterList = [];
List<ReadReferencesRecord> currentCachedReadReferenceList = [];

//Function? setStateCallback;

//ChaptersRecord? currentCachedChapter;
//ReadReferencesRecord? currentCachedReadRecord;
List<ConnectedUsersRecord> currentCachedConnectedUsers = [];
*/

RealtimeSubscription? hyperbookDisplaySubscription;
RealtimeSubscription? hyperbookEditSubscription;
RealtimeSubscription? chapterChapterSubscription;
RealtimeSubscription? chapterReadReferenceSubscription;
List<String> chapterSubscriptionStringList = [];
List<String> readReferenceSubscriptionStringList = [];
// RealtimeSubscription? drawMapPageChapterSubscription;
// RealtimeSubscription? drawMapPageReadReferenceSubscription;

const databaseId = 'default';
const bucketId = 'testBucket';
const collectionId = 'usernames';

const double kPhonewWidthThreashold = 650;
const double kIntroductionChapterXCoord = 50.1;
const double kIntroductionChapterYCoord = 100.2;
const double kMinRandomXCoord = 20;
const double kMinRandomYCoord = 20;
const double kMaxRandomXCoord = 300;
const double kMaxRandomYCoord = 300;
const double zoomChangeMultiplyer = 1.1;

const String kStorageFilenameSpitString = '_';
const String kStorageFilenameStartString = '/*';
const String kStorageFilenameEndString = '*/';

const double kChickletHeight = 40;
const double kHeightMapTitle = 50;

const double kMapPreferenceButtonWidth = 100;
const double kNodeButtonWidth = 40;
const double kMapNodeBorderWidth = 5;
const int kMaxBlurbLengthOnMap = 50;

const String kMessageSpitCharacter = '~';

const double kStateSelectorWidthFactor = 0.8;
const double kStateSelectorHeight = 35.0;


Random random = Random();
Client? client;
Databases? appwriteDatabases;
String result = 'XXX';
List<Map<String, dynamic>> items = [];
Account? account;
models.User? loggedInUser;
bool loggedIn = false;
bool hyperbookDisplayIsSubscribed = false;
bool hyperbookEditIsSubscribed = false;
bool chapterReadPageChapterAppIsSubscribed = false;
bool chapterReadPageReadReferenceAppIsSubscribed = false;
bool drawMapPageChapterAppIsSubscribed = false;
bool drawMapPageReadReferenceAppIsSubscribed = false;
bool isDrawingMap = false;
// DocumentReference chapterClicked = DocumentReference(path: '');
bool resetPasswordCommandRecived = false;
bool chapterHasBeenEdited = false;

const int kUserLevelNotLoggedIn = 0;
const int kUserLevelFree = 1;
const int kUserLevelPro = 2;
const int kUserLevelSupervisor = 99;

const double kAbbBarButtonSize = 40;
const double kArrowPadSize = 100;
const double mapShiftIncrement = 15.0;
const double kDefaultNodeSize = 40.0;

const String kGuestUserDisplayName = 'Guest';

const kConectedUserNodeSizePrefLabel = 'conectedUserNodeSize';
const kConectedUserXCoordPrefLabel = 'xCoord';
const kConectedUserYCoordPrefLabel = 'yCoord';
const kConectedUserReadStateIndexPrefLabel = 'readStateIndex';
const kConectedUserColors = 'colors';

const double kMapNodeMoveMinChange = 2.0;
const int kLimitDatabaseListDocuments = 1000;

const PageTransitionType kStandardPageTransitionType =
    PageTransitionType.leftToRight;
const Duration kStandardTransitionTime = Duration(milliseconds: 1000);
const Duration kStandardReverseTransitionTime = Duration(milliseconds: 300);

bool showLogoEtcOnMap = true;
bool isIncomingResetPassword = false;

DocumentReference? _currentHyperbook;
DocumentReference? get currentHyperbook => _currentHyperbook;
set currentHyperbook(DocumentReference? value) {
  _currentHyperbook = value;
}

class ConstraintsRecord {
  int? noOfHyperbooks;
  int? noOfUsersPerHyperbook;
  int? level;
  ConstraintsRecord(
      {this.noOfHyperbooks, this.noOfUsersPerHyperbook, this.level});
}

List<ConstraintsRecord> constraintsMatrix = [];
DateTime? lastCheckedConstraints;

Future<void> loadConstraisMatrix() async {
  print('(CC6)');
  if (lastCheckedConstraints != null) {
    print('(CC3)${DateTime.now().difference(lastCheckedConstraints!).inDays}');
  } else {
    print('(CC4)');
  }
  if ((lastCheckedConstraints == null) ||
      (DateTime.now().difference(lastCheckedConstraints!).inDays > 1)) {
    constraintsMatrix = await listConstraintsList();
  }
}

/*
const kRoleNone = 'None';
const kRoleObserver = 'Observer';
const kRoleReader = 'Reader';
const kRoleReviewer = 'Reviewer';
const kRoleContributor = 'Contributor';
const kRoleEditor = 'Editor';
const kRoleAuthor = 'Author';*/

void initAppwrite() {
  client = Client()
      .setEndpoint(endpoint)
      .setProject(project)
      .setDevKey(devKey)
      .setSelfSigned();
  account = Account(client!);
}

/*
Client client = Client();
client
    .setEndpoint('https://intelvid.co.uk:83/v1')
.setProject('67de63e50016722dfea7')
    .setSelfSigned(status: true); // For self signed certificates, only use for development;
*/

@JsonSerializable()
class DocumentReference {
  String? path;
  DocumentReference({this.path = '0'});
  factory DocumentReference.fromJson(Map<String, dynamic> json) =>
      _$DocumentReferenceFromJson(json);
  Map<String, dynamic> toJson() => _$DocumentReferenceToJson(this);
}

@JsonSerializable()
class HyperbooksRecord {
  DocumentReference? reference;
  DocumentReference? moderator;
  String? title;
  String? blurb;
  DocumentReference? startChapter;
  String? nonMemberRole;
  DateTime? createdTime;
  DateTime? modifiedTime;
  String? moderatorDisplayName;
  HyperbooksRecord({
    this.reference,
    this.moderator,
    this.title,
    this.blurb,
    this.startChapter,
    this.nonMemberRole,
    this.modifiedTime,
    this.createdTime,
    this.moderatorDisplayName,
  });

  factory HyperbooksRecord.fromJson(Map<String, dynamic> json) =>
      _$HyperbooksRecordFromJson(json);
  Map<String, dynamic> toJson() => _$HyperbooksRecordToJson(this);
}

@JsonSerializable()
class ConnectedUsersRecord {
  DocumentReference? reference;
  DocumentReference? user;
  String? status;
  String? displayName;
  String? requesting;
  DocumentReference? parent;
  double? nodeSize;
  ConnectedUsersRecord({
    this.reference,
    this.user,
    this.status,
    this.displayName,
    this.requesting,
    this.parent,
    this.nodeSize,
  });
  factory ConnectedUsersRecord.fromJson(Map<String, dynamic> json) =>
      _$ConnectedUsersRecordFromJson(json);
  Map<String, dynamic> toJson() => _$ConnectedUsersRecordToJson(this);
}

@JsonSerializable()
class ChaptersRecord {
  DocumentReference? reference;
  String? title;
  String? body;
  DocumentReference? author;
  double? xCoord;
  double? yCoord;
  DateTime? createdTime;
  DateTime? modifiedTime;
  DocumentReference? parent;
  String? authorDisplayName;

  ChaptersRecord({
    this.reference,
    this.title,
    this.body,
    this.author,
    this.xCoord,
    this.yCoord,
    this.createdTime,
    this.modifiedTime,
    this.parent,
    this.authorDisplayName,
  });
  factory ChaptersRecord.fromJson(Map<String, dynamic> json) =>
      _$ChaptersRecordFromJson(json);
  Map<String, dynamic> toJson() => _$ChaptersRecordToJson(this);
}

@JsonSerializable()
class UsersRecord {
  DocumentReference? reference;
  String? email;
  String? displayName;
  DateTime? createdTime;
  String? phoneNumber;
  List<int>? chapterColorInts;
  DocumentReference? userReference;
  int? userLevel;
  String? userMessage;

  UsersRecord({
    this.reference,
    this.email,
    this.displayName,
    this.createdTime,
    this.phoneNumber,
    this.chapterColorInts,
    this.userReference,
    this.userLevel,
    this.userMessage,
  });
  factory UsersRecord.fromJson(Map<String, dynamic> json) =>
      _$UsersRecordFromJson(json);
  Map<String, dynamic> toJson() => _$UsersRecordToJson(this);
}

@JsonSerializable()
class ReadReferencesRecord {
  DocumentReference? reference;
  DocumentReference? chapter;
  DocumentReference? hyperbook;
  int? readStateIndex;
  double? xCoord;
  double? yCoord;
  DocumentReference? parent;
  ReadReferencesRecord({
    this.reference,
    this.chapter,
    this.hyperbook,
    this.readStateIndex,
    this.xCoord,
    this.yCoord,
    this.parent,
  });
  factory ReadReferencesRecord.fromJson(Map<String, dynamic> json) =>
      _$ReadReferencesRecordFromJson(json);
  Map<String, dynamic> toJson() => _$ReadReferencesRecordToJson(this);
}

List<HyperbooksRecord> hyperbookList = [];

@JsonSerializable()
class CachedHyperbook {
  HyperbooksRecord? hyperbook;
  // ConnectedUsersRecord? connectedUser;
  List<ConnectedUsersRecord> connectedUserList = [];
  List<ChaptersRecord> chapterList = [];
  List<ReadReferencesRecord> readReferenceList = [];
  CachedHyperbook(
    HyperbooksRecord? hyperbook,
    //ConnectedUsersRecord? connectedUser,
    List<ConnectedUsersRecord> connectedUserList,
    List<ChaptersRecord> chapterList,
  ) {
    this.hyperbook = hyperbook;
    // this.connectedUser = connectedUser;
    this.connectedUserList.clear;
    for (ConnectedUsersRecord c in connectedUserList) {
      this.connectedUserList.add(c);
    }
    for (ChaptersRecord c in chapterList) {
      this.chapterList.add(c);
    }
    //%print(
    //  '(N2080)${this.hyperbook!.title}¤¤¤¤${this.connectedUserList.length}');
  }
  factory CachedHyperbook.fromJson(Map<String, dynamic> json) =>
      _$CachedHyperbookFromJson(json);
  Map<String, dynamic> toJson() => _$CachedHyperbookToJson(this);
}

@JsonSerializable()
class HyperbookLocalDB {
  // HyperbookLocalDB({this.hyperbook});

  HyperbooksRecord? hyperbook;
  List<ChaptersRecord> chapterList = [];
  List<ReadReferencesRecord> readReferenceList = [];
  List<ConnectedUsersRecord> connectedUserList = [];
  int? workingChapterIndex;
  int? workingReadReferenceIndex;
  int? workingConnectedUserIndex;
  HyperbookLocalDB({
    required HyperbooksRecord? hyperbook,
    //ConnectedUsersRecord? connectedUser,
    List<ConnectedUsersRecord>? connectedUserList,
    List<ChaptersRecord>? chapterList,
  }) {
    this.hyperbook = hyperbook;
    // this.connectedUser = connectedUser;
    if (connectedUserList != null) {
      this.connectedUserList.clear;
      for (ConnectedUsersRecord c in connectedUserList!) {
        this.connectedUserList.add(c);
      }
    }
    if (chapterList != null) {
      for (ChaptersRecord c in chapterList!) {
        this.chapterList.add(c);
      }
    }
    //>print('(RR5)${this.hyperbook!.title}');
  }
  factory HyperbookLocalDB.fromJson(Map<String, dynamic> json) =>
      _$HyperbookLocalDBFromJson(json);
  Map<String, dynamic> toJson() => _$HyperbookLocalDBToJson(this);
}

@JsonSerializable()
class HyperbookUsers {
  List<UsersRecord>? userList;
  List<ReadReferencesRecord>? readReferenceList;
  HyperbookUsers({
    this.userList,
    this.readReferenceList,
  });
  factory HyperbookUsers.fromJson(Map<String, dynamic> json) =>
      _$HyperbookUsersFromJson(json);
  Map<String, dynamic> toJson() => _$HyperbookUsersToJson(this);
}

@JsonSerializable()
class HyperbookArchive {
  HyperbookLocalDB? hyperbookLocalDB;
  HyperbookUsers? hyperbookUsers;
  HyperbookArchive({
    this.hyperbookLocalDB,
    this.hyperbookUsers,
  });
  factory HyperbookArchive.fromJson(Map<String, dynamic> json) =>
      _$HyperbookArchiveFromJson(json);
  Map<String, dynamic> toJson() => _$HyperbookArchiveToJson(this);
}

Future<models.Document> createDocument(
    {required DocumentReference? collection,
    required Map? data,
    String id = ''}) async {
  if (id == '') {
    id = ID.unique();
  }
  appwriteDatabases = Databases(client!);
  //>print('(N100A)${id}////${data}::::${collection!.path}');
  models.Document doc = await appwriteDatabases!.createDocument(
    databaseId: databaseRef.path!,
    collectionId: collection!.path!,
    documentId: id,
    data: data!,
  );
  //>print('(N100B)${doc}');
  return doc;
}

Future<models.DocumentList> listDocuments({
  DocumentReference? collection,
  String? orderByAttribute,
}) async {
  appwriteDatabases = Databases(client!);
  print(
      '(N11A)${appwriteDatabases!.client.endPoint}////${collection!.path}((((${orderByAttribute}');
  print('(N11B)${databaseRef.path}////${collection!.path}');
  models.DocumentList? docs;
  if (orderByAttribute == null ) {
    docs = await appwriteDatabases!.listDocuments(
      databaseId: databaseRef.path!,
      collectionId: collection!.path!,
      queries: [
        Query.limit(kLimitDatabaseListDocuments),
      ],
    );
    print('(N11C)${docs}');
  } else {
    docs = await appwriteDatabases!.listDocuments(
      databaseId: databaseRef.path!,
      collectionId: collection!.path!,
      queries: [
        Query.limit(kLimitDatabaseListDocuments),
        Query.orderAsc(orderByAttribute),
      ],
    );
    print('(N11E)${docs}');
  }
  print('(N11F)${docs.documents.length}');
  print('(N11G)${docs!.documents}');
  return docs;
}

Future<models.Document> getDocument({
  DocumentReference? collection,
  DocumentReference? document,
}) async {
  appwriteDatabases = Databases(client!);
  print(
      '(N2011A)${databaseRef.path}<<<<${collection!.path}++++${document!.path}');
  models.Document doc = await appwriteDatabases!.getDocument(
    databaseId: databaseRef.path!,
    collectionId: collection!.path!,
    documentId: document!.path!,
    queries: [],
  );
  print('(N2011B)${doc.$id}');
  return doc;
}

Future<void> updateDocument({
  DocumentReference? collection,
  DocumentReference? document,
  Map<String, dynamic>? data,
}) async {
  appwriteDatabases = Databases(client!);
  //>print('(N2011C)${data}////${collection!.path}++++${document!.path}');688c919e8a6d84adb201
  models.Document doc = await appwriteDatabases!.updateDocument(
    databaseId: databaseRef.path!,
    collectionId: collection!.path!,
    documentId: document!.path!,
    data: data,
  );
  // //>print('(N2021D)${document.path}');
  return;
}

Future<void> updateConnectedUserRole({
  required DocumentReference hyperbook,
  required DocumentReference user,
  required String newRole,
  String displayName = '',
}) async {
  models.DocumentList connectedUserReferenceList =
      await listDocumentsWithTwoQueryDocumentReferences(
    collection: connectedUsersRef,
    attribute1: 'user',
    value1: user,
    attribute2: 'parent',
    value2: hyperbook,
  );
  //>print('(CU5)${connectedUserReferenceList.documents.length}');
  if (connectedUserReferenceList.documents.isEmpty) {
    createConnectedUserX(
        user: user,
        status: newRole,
        displayName: displayName,
        requesting: '',
        parent: hyperbook,
        nodeSize: kDefaultNodeSize);
    return;
  } else {
    if (connectedUserReferenceList.documents.first.data['user'].path == '') {
      //this means that the user has been granted access before becoming hyperbook app user
    }
  }
}

Future<void> deleteDocument({
  required DocumentReference? collection,
  required DocumentReference? document,
}) async {
  appwriteDatabases = Databases(client!);
  //>print('(ND4)${collection!.path}++++${document!.path}');
  try {
    await appwriteDatabases!.deleteDocument(
      databaseId: databaseRef.path!,
      collectionId: collection!.path!,
      documentId: document!.path!,
    );
  } on AppwriteException catch (e) {
    //>print('(ND6)${e.message}&&&&${e.code}====${e.code}');
  }
  //>print('(ND5)');
  return;
}

Future<models.DocumentList> listDocumentsWithOneQueryDocumentReference({
  DocumentReference? collection,
  String attribute = '',
  DocumentReference? value,
  String? orderByAttribute,
}) async {
  appwriteDatabases = Databases(client!);
  models.DocumentList docs = models.DocumentList(total: 0, documents: []);
//>  print(
  //>   '(N7A)${attribute}&&&&${value!.path}////${databaseRef.path}ÅÅÅÅ${collection!.path}',
  // );
  //>print('(N7ZA)${appwriteDatabases}>>>>${collection}<<<<${value}');
  try {
    if (orderByAttribute == null) {
      docs = await appwriteDatabases!.listDocuments(
        databaseId: databaseRef.path!,
        collectionId: collection!.path!,
        queries: [
          Query.equal(attribute, value!.path),
          Query.limit(kLimitDatabaseListDocuments),
        ],
      );
    } else {
      docs = await appwriteDatabases!.listDocuments(
        databaseId: databaseRef.path!,
        collectionId: collection!.path!,
        queries: [
          Query.equal(attribute, value!.path),
          Query.limit(kLimitDatabaseListDocuments),
          Query.orderAsc(orderByAttribute),
        ],
      );
    }
  } /*on AppwriteException */ catch (e) {
    //  //>print('(N8A)${e.message}&&&&${e.code}====${e.code}');
    //>print('(N8B)${e}');
  }
  // //>print('(N9A)${docs.documents.length}');
  // if(docs.documents.length > 0) {
  //   //>print('(N9)${docs.documents.length}>>>>${docs.documents.first.$id}<<<<${docs.documents.first.data.entries}');
  // }
  return docs;
}

Future<models.DocumentList> listDocumentsWithTwoQueryDocumentReferences({
  DocumentReference? collection,
  String attribute1 = '',
  DocumentReference? value1,
  String attribute2 = '',
  DocumentReference? value2,
}) async {
  appwriteDatabases = Databases(client!);
  models.DocumentList docs = models.DocumentList(total: 0, documents: []);
  //> print(
  //>  '(NY10)${attribute1}&&&&${value1!.path}////${databaseRef.path}ÅÅÅÅ${collection!.path}',
  //> );
  //>print('(NY11)${appwriteDatabases}>>>>${collection}<<<<${value1}');
  try {
    docs = await appwriteDatabases!.listDocuments(
      databaseId: databaseRef.path!,
      collectionId: collection!.path!,
      queries: [
        Query.equal(attribute1, value1!.path),
        Query.equal(attribute2, value2!.path),
        Query.limit(kLimitDatabaseListDocuments),
      ],
    );
  } /*on AppwriteException */ catch (e) {
    //  //>print('(N8A)${e.message}&&&&${e.code}====${e.code}');
    //>print('(NY12${e}');
  }
  //>print('(NY13)${docs.documents.length}>>>>${docs.documents}<<<<${docs.total}');
  return docs;
}

Future<models.DocumentList> listDocumentsWithOneQueryString({
  DocumentReference? collection,
  String attribute = '',
  String? value,
}) async {
  appwriteDatabases = Databases(client!);
  models.DocumentList? docs;
  //> print(
  //>   '(N207A)${attribute}&&&&${value}////${databaseRef.path}ÅÅÅÅ${collection!.path}',
//>  );
  //>print('(N7ZB)${appwriteDatabases}>>>>${collection}<<<<${value}');
  try {
    docs = await appwriteDatabases!.listDocuments(
      databaseId: databaseRef.path!,
      collectionId: collection!.path!,
      queries: [
        Query.equal(attribute, value!),
        Query.limit(kLimitDatabaseListDocuments)
      ],
    );
  } on AppwriteException catch (e) {
    //  //>print('(N8A)${e.message}&&&&${e.code}====${e.code}');
    //>print('(N208B)${e}');
  }
  //> print(
  //>     '(N2009)${appwriteDatabases!.client.endPoint}>>>>${collection.path}<<<<${value}');
  return docs!;
}

Future<HyperbooksRecord> createHyperbook({
  required DocumentReference? moderator,
  required String? title,
  required String? blurb,
  required DocumentReference? startChapter,
  required String? nonMemberRole,
  required String? moderatorDisplayName,
  required DateTime? createdTime,
  required DateTime? modifiedTime,
  String id = '',
}) async {
  //>//>('(NW60)${id}');
  models.Document doc = await createDocument(
    collection: hyperbooksRef,
    data: {
      'moderator': moderator!.path,
      'title': title,
      'blurb': blurb,
      'startChapter': startChapter!.path,
      'nonMemberRole': nonMemberRole,
      'moderatorDisplayName': moderatorDisplayName,
      'createdTime': createdTime!.toIso8601String(),
      'modifiedTime': modifiedTime!.toIso8601String(),
    },
    id: id,
  );
  //>print('(NW61)${doc}');
  HyperbooksRecord h = HyperbooksRecord(
    reference: DocumentReference(path: doc.$id),
    moderator: moderator,
    title: title,
    blurb: blurb,
    startChapter: startChapter,
    nonMemberRole: nonMemberRole,
    createdTime: createdTime,
    modifiedTime: modifiedTime,
    moderatorDisplayName: moderatorDisplayName,
  );
  return h;
}

HyperbooksRecord fromDatabaseHyperbookMap({
  Map<String, dynamic>? docMap,
}) {
  HyperbooksRecord h = HyperbooksRecord(
    reference: DocumentReference(path: docMap!['\$id'] as String),
    moderator: DocumentReference(path: docMap['moderator'] as String),
    title: docMap['title'] as String,
    blurb: docMap['blurb'] as String,
    startChapter: DocumentReference(path: docMap['startChapter'] as String),
    nonMemberRole: docMap['nonMemberRole'] as String,
    createdTime: DateTime.parse(docMap['createdTime'] as String),
    modifiedTime: DateTime.parse(docMap['modifiedTime'] as String),
    moderatorDisplayName: docMap['moderatorDisplayName'] as String,
  );
  return h;
}

ConnectedUsersRecord fromDatabaseConnectedUserMap(
    {Map<String, dynamic>? docMap}) {
  double nodeSize = kDefaultNodeSize;
  bool isInt = docMap!['nodeSize'] is int;
  if (isInt) {
    int x = docMap['nodeSize'] as int;
    nodeSize = x.toDouble();
  } else {
    nodeSize = docMap['nodeSize'] as double;
  }
  ConnectedUsersRecord c = ConnectedUsersRecord(
    reference: DocumentReference(path: docMap!['\$id'] as String),
    user: DocumentReference(path: (docMap['user'] as String?)),
    status: (docMap['status'] as String?),
    displayName: (docMap['displayName'] as String?),
    requesting: (docMap['requesting'] as String?),
    parent: DocumentReference(path: (docMap['parent'] as String?)),
    nodeSize: nodeSize,
  );
  return c;
}

ChaptersRecord fromDatabaseChapterMap({
  Map<String, dynamic>? docMap,
}) {
  double doubleXCoord = 0.0;

  bool isInt = docMap!['xCoord'] is int;
  if (isInt) {
    int x = docMap['xCoord'] as int;
    doubleXCoord = x.toDouble();
  } else {
    doubleXCoord = docMap['xCoord'] as double;
  }
  double doubleYCoord = 0.0;
  isInt = docMap['yCoord'] is int;
  if (isInt) {
    int y = docMap['yCoord'] as int;
    doubleYCoord = y.toDouble();
  } else {
    doubleYCoord = docMap['yCoord'] as double;
  }
  ChaptersRecord c = ChaptersRecord(
    reference: DocumentReference(path: docMap!['\$id'] as String),
    title: (docMap['title'] as String?),
    body: (docMap['body'] as String?),
    author: DocumentReference(path: (docMap['author'] as String?)),
    xCoord: doubleXCoord,
    yCoord: doubleYCoord,
    createdTime: DateTime.parse(docMap['createdTime'] as String),
    modifiedTime: DateTime.parse(docMap['modifiedTime'] as String),
    parent: DocumentReference(path: (docMap['parent'] as String?)),
    authorDisplayName: (docMap['authorDisplayName'] as String?),
  );
  return c;
}

ReadReferencesRecord fromDatabaseReadReferenceMap({
  Map<String, dynamic>? docMap,
}) {
  double doubleXCoord = 0.0;

  bool isInt = docMap!['xCoord'] is int;
  if (isInt) {
    int x = docMap['xCoord'] as int;
    doubleXCoord = x.toDouble();
  } else {
    doubleXCoord = docMap['xCoord'] as double;
  }
  double doubleYCoord = 0.0;
  isInt = docMap['yCoord'] is int;
  if (isInt) {
    int y = docMap['yCoord'] as int;
    doubleYCoord = y.toDouble();
  } else {
    doubleYCoord = docMap['yCoord'] as double;
  }
  ReadReferencesRecord c = ReadReferencesRecord(
    reference: DocumentReference(path: docMap!['\$id'] as String),
    chapter: DocumentReference(path: (docMap['chapter'] as String?)),
    hyperbook: DocumentReference(path: (docMap['hyperbook'] as String?)),
    readStateIndex: (docMap['readStateIndex'] as int),
    xCoord: doubleXCoord,
    yCoord: doubleYCoord,
    parent: DocumentReference(path: (docMap['parent'] as String?)),
  );
  return c;
}

Future<ChaptersRecord> createChapterX({
  required String? title,
  required String? body,
  required DocumentReference? author,
  required double? xCoord,
  required double? yCoord,
  required DateTime? createdTime,
  required DateTime? modifiedTime,
  required DocumentReference? parent,
  required String? authorDisplayName,
  String id = '',
}) async {
  //>print('(N101)${authorDisplayName}');
  models.Document doc = await createDocument(
    collection: chaptersRef,
    data: {
      'title': title,
      'body': body,
      'author': author!.path,
      'xCoord': xCoord,
      'yCoord': yCoord,
      'createdTime': createdTime!.toIso8601String(),
      'modifiedTime': modifiedTime!.toIso8601String(),
      'parent': parent!.path,
      'authorDisplayName': authorDisplayName,
    },
    id: id,
  );
  ChaptersRecord c = ChaptersRecord(
    reference: DocumentReference(path: doc.$id),
    title: title,
    body: body,
    author: author,
    xCoord: xCoord,
    yCoord: yCoord,
    createdTime: createdTime,
    modifiedTime: modifiedTime,
    parent: parent,
    authorDisplayName: authorDisplayName,
  );
  // currentCachedChapterList.add(c);
/*#
  int? hyperbookIndex = getCurrentHyperbookIndex(parent);
  if (hyperbookIndex != null) {
    cachedHyperbookList[hyperbookIndex].chapterList.add(c);
  }
*/
  //>print('(CH30)');

  return c;
}

Future<ReadReferencesRecord> createReadReferenceX({
  required DocumentReference? chapter,
  required DocumentReference? hyperbook,
  required int? readStateIndex,
  required double? xCoord,
  required double? yCoord,
  required DocumentReference? parent,
  String id = '',
}) async {
  //>print('(N110)${chapter!.path}____${parent!.path}');
  models.Document doc = await createDocument(
    collection: readReferencesRef,
    data: {
      'chapter': chapter!.path,
      'hyperbook': hyperbook!.path,
      'readStateIndex': readStateIndex,
      'xCoord': xCoord,
      'yCoord': yCoord,
      'parent': parent!.path,
    },
    id: id,
  );
  ReadReferencesRecord r = ReadReferencesRecord(
    reference: DocumentReference(path: doc.$id),
    chapter: chapter,
    hyperbook: hyperbook,
    readStateIndex: readStateIndex,
    xCoord: xCoord,
    yCoord: yCoord,
    parent: parent,
  );
  //currentCachedReadReferenceList.add(r);
/*#
  int? hyperbookIndex = getCurrentHyperbookIndex(parent);
  if (hyperbookIndex != null) {
    cachedHyperbookList[hyperbookIndex].readReferenceList.add(r);
  }
*/

  return r;
}

Future<ConnectedUsersRecord> createConnectedUserX({
  required DocumentReference? user,
  required String? status,
  required String? displayName,
  required String? requesting,
  required DocumentReference? parent, //hyperbook
  String id = '',
  required double? nodeSize,
}) async {
  ConnectedUsersRecord? c;
  //>print('(NW2000)${nodeSize}');

  models.Document doc = await createDocument(
    collection: connectedUsersRef,
    data: {
      'user': user!.path,
      'status': status,
      'displayName': displayName,
      'requesting': requesting,
      'parent': parent!.path,
      'nodeSize': nodeSize,
    },
    id: id,
  );
  c = ConnectedUsersRecord(
    reference: DocumentReference(path: doc.$id),
    user: user,
    status: status,
    displayName: displayName,
    requesting: requesting,
    parent: parent,
    nodeSize: nodeSize,
  );

/*  addConnectedUserToCachedHyperbookList(
    hyperbook: parent,
    connectedUser: c,
  );*/
  //>print('(NY3)');
  return c;
}

Future<ConnectedUsersRecord> getOrCreateConnectedUser({
  DocumentReference? user,
  String? status,
  String? displayName,
  String? requesting,
  DocumentReference? parent,
  double? nodeSize,
}) async {
  List<ConnectedUsersRecord> cc =
      await listConnectedUsersList(parent: parent, user: user);
  //>print('(NY9)${cc.length}');
  if (cc.length < 1) {
    ConnectedUsersRecord c = await createConnectedUserX(
      user: user,
      status: status,
      displayName: displayName,
      requesting: requesting,
      parent: parent,
      nodeSize: nodeSize,
    );
    return c;
  } else {
    return cc[0];
  }
}

/*Future<ReadReferencesRecord> getOrdCreateReaReference({
  DocumentReference? user,
  DocumentReference? hyperbook,
  ChaptersRecord? chapter,
}) async {
  List<ReadReferencesRecord> rr =
      await listReadReferencsList(parent: user, hyperbook: hyperbook);
  //>print('(NQ2)${rr.length}');
  if (rr.length < 1) {
    //>print('(NQ3A)${rr.length}');

    return await createReadReferenceX(
      chapter: chapter!.reference,
      hyperbook: hyperbook,
      readStateIndex: kNotVisitedIndex,
      xCoord: chapter.xCoord,
      yCoord: chapter.yCoord,
      parent: user,
    );
  } else {
    //>print('(NQ20)${rr.length}^^^^${user!.path}');
    for (var r in rr) {
      //>print('(NQ20A)${r.chapter!.path}||||${chapter!.reference!.path}');
      if (r.chapter!.path == chapter!.reference!.path) {
        return r;
      }
    }
    //>print('(NQ3B)${chapter!.reference!.path}');
    ReadReferencesRecord createdR = await createReadReferenceX(
      chapter: chapter!.reference,
      hyperbook: hyperbook,
      readStateIndex: kNotVisitedIndex,
      xCoord: chapter.xCoord,
      yCoord: chapter.yCoord,
      parent: user,
    );

    print(
        '(NQ3C)${createdR.reference!.path}^^^^${createdR.chapter!.path}&&&&${createdR.parent!.path}');
    return createdR;
  }
}*/

Future<UsersRecord> createUser({
  DocumentReference? reference,
  String? email,
  String? displayName,
  DateTime? createdTime,
  String? phoneNumber,
  List<int>? chapterColorInts,
  DocumentReference? userReference,
  int? userLevel,
  String? userMessage,
  String id = '',
}) async {
  //>print('(M10`)${createdTime!.hour}');
  models.Document doc = await createDocument(
    collection: usersRef,
    data: {
      'email': email,
      'displayName': displayName,
      'createdTime': createdTime!.toIso8601String(),
      'phoneNumber': phoneNumber,
      'chapterColorInts': chapterColorInts,
      'userReference': userReference!.path,
      'userLevel': userLevel,
      'userMessage': userMessage,
    },
    id: id,
  );
  UsersRecord u = UsersRecord(
    reference: DocumentReference(path: doc.$id),
    email: email,
    displayName: displayName,
    createdTime: createdTime,
    phoneNumber: phoneNumber,
    chapterColorInts: chapterColorInts,
    userReference: userReference,
    userLevel: userLevel,
    userMessage: userMessage,
  );
  return u;
}

Future<UsersRecord> getUser({DocumentReference? document}) async {
  models.Document doc =
      await getDocument(collection: usersRef, document: document);
  print(
       '(M1)${doc.data}&&&&${doc.data['chapterColorInts'].runtimeType}****${doc.data['chapterColorInts']}');
  List<int> colorInts = [];
  List<dynamic> dyn = doc.data['chapterColorInts'] as List<dynamic>;
  for (var x in dyn) {
    colorInts.add(x as int);
  }
  print('(M1A)${doc.data['displayName']}');
  UsersRecord u = UsersRecord(
    reference: document,
    email: (doc.data['email']) as String,
    displayName: (doc.data['displayName']) as String,
    createdTime: DateTime.parse(doc.data['createdTime'] as String),
    phoneNumber: ((doc.data['phoneNumber']) ?? '') as String,
    chapterColorInts: colorInts,
    userReference:
        (DocumentReference(path: (doc.data['userReference']) as String)),
    userLevel: (doc.data['userLevel']) as int,
    userMessage: (doc.data['userMessage'] as String?),
  );
  //>print('(N2005)${u}');
  return u;
}

Future<ChaptersRecord> getChapter({DocumentReference? document}) async {
  models.Document d =
      await getDocument(collection: chaptersRef, document: document);
  ////>print('(M1)${doc.data['chapterColorInts'].runtimeType}****${doc.data['chapterColorInts']}');
  double doubleXCoord = 0.0;

  bool isInt = d.data['xCoord'] is int;
  if (isInt) {
    int x = d.data['xCoord'] as int;
    doubleXCoord = x.toDouble();
  } else {
    doubleXCoord = d.data['xCoord'] as double;
  }
  double doubleYCoord = 0.0;
  isInt = d.data['yCoord'] is int;
  if (isInt) {
    int y = d.data['yCoord'] as int;
    doubleYCoord = y.toDouble();
  } else {
    doubleYCoord = d.data['yCoord'] as double;
  }
  ChaptersRecord c = ChaptersRecord(
    reference: DocumentReference(path: d.$id),
    title: (d.data['title'] as String?),
    body: (d.data['body'] as String?),
    author: DocumentReference(path: (d.data['author'] as String?)),
    xCoord: doubleXCoord,
    yCoord: doubleYCoord,
    createdTime: DateTime.parse(d.$createdAt),
    modifiedTime: DateTime.parse(d.$updatedAt),
    parent: DocumentReference(path: (d.data['parent'] as String?)),
    authorDisplayName: (d.data['authorDisplayName'] as String?),
  );
  //>print('(N4005)${c}');
  return c;
}

Future<ReadReferencesRecord> getReadReference(
    {DocumentReference? document}) async {
  models.Document d =
      await getDocument(collection: readReferencesRef, document: document);
  ////>print('(M101)${doc.data['chapterColorInts'].runtimeType}****${doc.data['chapterColorInts']}');
  double doubleXCoord = 0.0;

  bool isInt = d.data['xCoord'] is int;
  if (isInt) {
    int x = d.data['xCoord'] as int;
    doubleXCoord = x.toDouble();
  } else {
    doubleXCoord = d.data['xCoord'] as double;
  }
  double doubleYCoord = 0.0;
  isInt = d.data['yCoord'] is int;
  if (isInt) {
    int y = d.data['yCoord'] as int;
    doubleYCoord = y.toDouble();
  } else {
    doubleYCoord = d.data['yCoord'] as double;
  }

  ReadReferencesRecord r = ReadReferencesRecord(
    reference: DocumentReference(path: d.$id),
    chapter: DocumentReference(path: (d.data['chapter'] as String?)),
    hyperbook: DocumentReference(path: (d.data['hyperbook'] as String?)),
    readStateIndex: (d.data['readStateIndex'] as int),
    xCoord: doubleXCoord,
    yCoord: doubleYCoord,
    parent: DocumentReference(path: (d.data['parent'] as String?)),
  );
  //>print('(N6005)${r}');
  return r;
}

Future<List<HyperbooksRecord>> listHyperbookList(
    {bool justCurrentUserAsModerator = false}) async {
  //>print('(N12)${justCurrentUserAsModerator}');
  models.DocumentList docs;
  if (justCurrentUserAsModerator) {
    docs = await listDocumentsWithOneQueryDocumentReference(
        collection: hyperbooksRef,
        attribute: 'moderator',
        value: currentUser!.reference,
        orderByAttribute: 'title');
  } else {
    docs = await listDocuments(
        collection: hyperbooksRef, orderByAttribute: 'title');
  }
  List<HyperbooksRecord> hh = [];
  for (models.Document d in docs.documents) {
    //>print('(N1)${d.$id}&&&&${d.data}');
    HyperbooksRecord h = HyperbooksRecord(
        reference: DocumentReference(path: d.$id),
        moderator: DocumentReference(path: (d.data['moderator'] as String?)),
        title: (d.data['title'] as String?),
        blurb: (d.data['blurb'] as String?),
        startChapter:
            DocumentReference(path: (d.data['startChapter'] as String?)),
        nonMemberRole: (d.data['nonMemberRole'] as String?),
        createdTime: DateTime.parse(d.$createdAt),
        modifiedTime: DateTime.parse(d.$updatedAt),
        moderatorDisplayName: (d.data['moderatorDisplayName'] as String?));
    hh.add(h);
  }
  //>print('(N1AA)${hh.length}');
  return hh;
}

Future<HyperbooksRecord> getHyperbook({DocumentReference? document}) async {
  models.Document d =
      await getDocument(collection: hyperbooksRef, document: document);
  ////>print('(M1)${doc.data['chapterColorInts'].runtimeType}****${doc.data['chapterColorInts']}');
  HyperbooksRecord h = HyperbooksRecord(
      reference: DocumentReference(path: d.$id),
      moderator: DocumentReference(path: (d.data['moderator'] as String?)),
      title: (d.data['title'] as String?),
      blurb: (d.data['blurb'] as String?),
      startChapter:
          DocumentReference(path: (d.data['startChapter'] as String?)),
      nonMemberRole: (d.data['nonMemberRole'] as String?),
      createdTime: DateTime.parse(d.$createdAt),
      modifiedTime: DateTime.parse(d.$updatedAt),
      moderatorDisplayName: (d.data['moderatorDisplayName'] as String?));
  //>print('(N5005)${h}');
  return h;
}

Future<List<ConnectedUsersRecord>> listConnectedUsersList({
  required DocumentReference? parent,
  required DocumentReference? user,
}) async {
  //>print('(NY20)${parent!.path}¤¤¤¤${user}');
  models.DocumentList? docs;
  if (user == null) {
    docs = await listDocumentsWithOneQueryDocumentReference(
      collection: connectedUsersRef,
      attribute: 'parent',
      value: parent,
    );
  } else {
    docs = await listDocumentsWithTwoQueryDocumentReferences(
      collection: connectedUsersRef,
      attribute1: 'parent',
      value1: parent,
      attribute2: 'user',
      value2: user,
    );
  }
  //>print('(NY21)${docs.documents.length}¤¤¤¤${docs.documents}');

  List<ConnectedUsersRecord> cc = [];
  for (models.Document d in docs.documents) {
    double nodeSize = kDefaultNodeSize;
    bool isInt = d.data['nodeSize'] is int;
    if (isInt) {
      int x = d.data['nodeSize'] as int;
      nodeSize = x.toDouble();
    } else {
      nodeSize = d.data['nodeSize'] as double;
    }
    ConnectedUsersRecord c = ConnectedUsersRecord(
      reference: DocumentReference(path: d.$id),
      user: DocumentReference(path: (d.data['user'] as String?)),
      status: (d.data['status'] as String?),
      displayName: (d.data['displayName'] as String?),
      requesting: (d.data['requesting'] as String?),
      parent: DocumentReference(path: (d.data['parent'] as String?)),
      nodeSize: nodeSize,
    );
    cc.add(c);
  }
  return cc;
}

/*Future<ConnectedUsersRecord> getRelevantConnectedUsersRecord({
  HyperbooksRecord? hyperbook,
  DocumentReference? user,
  String? displayName,
}) async {*/
/*List<ConnectedUsersRecord> uu = await listConnectedUsersList(
    parent: hyperbook,
  );*/

/*#
//#  CachedHyperbook? currentCachedHyperbookRecord;
  for (CachedHyperbook ch in cachedHyperbookList) {
    if (ch.hyperbook!.reference!.path == hyperbook!.reference!.path) {
      currentCachedHyperbookRecord = ch;
      break;
    }
  }
  //>print('(NY6)${user!.path}****${currentCachedHyperbookRecord}');
  ConnectedUsersRecord? currentConnectedUser;
  if (currentCachedHyperbookRecord != null) {
    for (ConnectedUsersRecord c
        in currentCachedHyperbookRecord.connectedUserList) {
      //>print('(NY4)${c.reference!.path}^^^^${c.user!.path}++++${user!.path}');
      if (c.user == user) {
        currentConnectedUser = c;
        break;
      }
    }
  }
  if (currentConnectedUser != null) {
    return currentConnectedUser;
  } else {
    currentConnectedUser = await createConnectedUser(
      user: user,
      status: hyperbook!.nonMemberRole,
      displayName: displayName,
      requesting: '',
      parent: hyperbook.reference,
      nodeSize: kDefaultNodeSize,
    );
  }
  //>print('(NY5)${currentConnectedUser.reference!.path}');
  return currentConnectedUser;
}
*/
/*

Future<void> updateConnectedUser() async {
  DocumentReference? connectedUs

}
*/

Future<List<ChaptersRecord>> listChaptersList({
  DocumentReference? parent,
}) async {
  //>print('(N106)${parent}¤¤¤¤${chaptersRef}');
  models.DocumentList docs = await listDocumentsWithOneQueryDocumentReference(
      collection: chaptersRef,
      attribute: 'parent',
      value: parent,
      orderByAttribute: 'title');
  List<ChaptersRecord> cc = [];
  for (models.Document d in docs.documents) {
    // print(
    //     '(NA1)${d.data['xCoord']}====${d.data['xCoord'].runtimeType}++++${d.data['yCoord']}****${d.data['xCoord'].runtimeType}');
    double doubleXCoord = 0.0;

    bool isInt = d.data['xCoord'] is int;
    if (isInt) {
      int x = d.data['xCoord'] as int;
      doubleXCoord = x.toDouble();
    } else {
      doubleXCoord = d.data['xCoord'] as double;
    }
    double doubleYCoord = 0.0;
    isInt = d.data['yCoord'] is int;
    if (isInt) {
      int y = d.data['yCoord'] as int;
      doubleYCoord = y.toDouble();
    } else {
      doubleYCoord = d.data['yCoord'] as double;
    }
    //>  print(
    //>   '(NZ1)${d.$updatedAt}&&&&${d.data['title']}££££${DateTime.parse(d.$updatedAt)}');
    ChaptersRecord c = ChaptersRecord(
      reference: DocumentReference(path: d.$id),
      title: (d.data['title'] as String?),
      body: (d.data['body'] as String?),
      author: DocumentReference(path: (d.data['author'] as String?)),
      xCoord: doubleXCoord,
      yCoord: doubleYCoord,
      createdTime: DateTime.parse(d.$createdAt),
      modifiedTime: DateTime.parse(d.$updatedAt),
      parent: DocumentReference(path: (d.data['parent'] as String?)),
      authorDisplayName: (d.data['authorDisplayName'] as String?),
    );
    cc.add(c);
  }
  return cc;
}

int xxx = 0;

Future<List<ReadReferencesRecord>> listReadReferencsList({
  required DocumentReference? parent,
  required DocumentReference? hyperbook,
}) async {
  //>print('(N706)${parent}');
  models.DocumentList? docs = await listDocumentsWithTwoQueryDocumentReferences(
    collection: readReferencesRef,
    attribute1: 'parent',
    value1: parent,
    attribute2: 'hyperbook',
    value2: hyperbook,
  );
  if (docs == null) {
    //>print('(NQ6A)');
    return [];
  }
  //>print('(NQ6B)${docs.documents.length}');
  List<ReadReferencesRecord> rr = [];
  for (models.Document d in docs.documents) {
    //  print(
    //      '(NA1)${d.data['xCoord']}====${d.data['xCoord'].runtimeType}++++${d.data.keys}****${d.data.values}^^^^${d.data.runtimeType}');
    double doubleXCoord = 0.0;
    bool isInt = d.data['xCoord'] is int;
    if (isInt) {
      int x = d.data['xCoord'] as int;
      doubleXCoord = x.toDouble();
    } else {
      doubleXCoord = d.data['xCoord'] as double;
    }
    double doubleYCoord = 0.0;
    isInt = d.data['yCoord'] is int;
    if (isInt) {
      int y = d.data['yCoord'] as int;
      doubleYCoord = y.toDouble();
    } else {
      doubleYCoord = d.data['yCoord'] as double;
    }
    ReadReferencesRecord r = ReadReferencesRecord(
      reference: DocumentReference(path: d.$id),
      chapter: DocumentReference(path: (d.data['chapter'] as String?)),
      hyperbook: DocumentReference(path: (d.data['hyperbook'] as String?)),
      readStateIndex: (d.data['readStateIndex'] as int),
      xCoord: doubleXCoord,
      yCoord: doubleYCoord,
      parent: DocumentReference(path: (d.data['parent'] as String?)),
    );
    rr.add(r);
  }
  //> if(rr.length == 0)//>print('(LD100)');
  for (int i = 0; i < rr.length; i++) {
    //>print('(LD101)${i}....${rr[i].reference!.path}----${rr[i].hyperbook!.path}====${rr[i].chapter!.path}');
  }
  return rr;
}

Future<List<UsersRecord>> listUsersListWithEmail({
  String? email,
}) async {
  models.DocumentList docs;
  //>print('(N2106)${email}¤¤¤¤${usersRef}');
  if (email == null) {
    docs = await listDocuments(
      collection: usersRef,
    );
  } else {
    docs = await listDocumentsWithOneQueryString(
      collection: usersRef,
      attribute: 'email',
      value: email,
    );
  }
  List<UsersRecord> uu = [];
  for (models.Document d in docs.documents) {
    List<dynamic> cCIList = d.data['chapterColorInts'] as List<dynamic>;
    List<int> cCListInt = [];
    for (var cCIItem in cCIList) {
      cCListInt.add(cCIItem as int);
    }
    //>print('(NY7)${cCListInt}');
    UsersRecord u = UsersRecord(
      reference: DocumentReference(path: d.$id),
      email: (d.data['email'] as String?),
      displayName: (d.data['displayName'] as String?),
      createdTime: DateTime.parse(d.data['createdTime'] as String),
      phoneNumber: (d.data['phoneNumber'] as String?),
      chapterColorInts: cCListInt,
      userReference:
          DocumentReference(path: (d.data['userReference'] as String?)),
      userLevel: (d.data['userLevel'] as int?),
      userMessage: (d.data['userMessage'] as String?),
    );
    uu.add(u);
  }
  return uu;
}

Future<List<ConstraintsRecord>> listConstraintsList() async {
  print('(CC10)${constraintsRef}');
  models.DocumentList docs;
  docs = await listDocuments(
      collection: constraintsRef, orderByAttribute: 'level');
  List<ConstraintsRecord> cc = [];
  for (models.Document d in docs.documents) {
    print('(CC1)${d.$id}&&&&${d.data}');
    ConstraintsRecord c = ConstraintsRecord(
      noOfHyperbooks: (d.data['noOfHyperbooks'] as int?),
      noOfUsersPerHyperbook: (d.data['noOfUsersPerHyperbook'] as int?),
      level: (d.data['level'] as int?),
    );
    cc.add(c);
  }
  print('(CC2)${cc.length}++++${cc}');
  return cc;
}

/*#
DocumentReference? tutorialHyperbook;
String tutorialHyperbookTitle = '';
String tutorialHyperbookBlurb = '';
DocumentReference? tutorialModerator;
DocumentReference? tutorialStartChapter;
void setupTutorial() {
  //>print('(SU11)${cachedHyperbookList.length}');
  for (int i = 0; i < cachedHyperbookList.length; i++) {
    //>print('(SU12)${cachedHyperbookList[i].hyperbook!.title}');
    if (cachedHyperbookList[i].hyperbook!.title == 'Hyperbook Tutorial') {
      tutorialHyperbook = cachedHyperbookList[i].hyperbook!.reference!;
      tutorialHyperbookTitle = cachedHyperbookList[i].hyperbook!.title!;
      tutorialModerator = cachedHyperbookList[i].hyperbook!.moderator;
      tutorialStartChapter = cachedHyperbookList[i].hyperbook!.startChapter;
      tutorialHyperbookBlurb = cachedHyperbookList[i].hyperbook!.blurb!;
      tutorialHyperbookBlurb = cachedHyperbookList[i].hyperbook!.blurb!;
      //>print('(SU13)${cachedHyperbookList[i].hyperbook!.reference!.path}');
      break;
    }
  }
}*/
//?
/*#Future<void> loadCachedChaptersReadReferencesCachedHyperbookIndex({
  required DocumentReference? hyperbook,
  required UsersRecord? user,
}) async {
  currentCachedHyperbookIndex =
      getCurrentCachedHyperbookIndex(hyperbook: hyperbook!);

  cachedHyperbookList[currentCachedHyperbookIndex!].chapterList =
      await listChaptersList(parent: hyperbook);
  print(
      '(NQ1)${cachedHyperbookList[currentCachedHyperbookIndex!].chapterList.length}');
  cachedHyperbookList[currentCachedHyperbookIndex!].readReferenceList.clear();
  for (ChaptersRecord c
      in cachedHyperbookList[currentCachedHyperbookIndex!].chapterList) {
    //>print('(NQ5)${c.title}');
    cachedHyperbookList[currentCachedHyperbookIndex!]
        .readReferenceList
        .add(await getOrCreateReadReference(
          user: currentUser!.reference,
          hyperbook: hyperbook,
          chapter: c,
        ));
  }
  // for (int i = 0; i < currentCachedConnectedUsers.length; i++) {
  //   print(
  //       '(MS9)${i}++++${currentCachedConnectedUsers[i].displayName}____${currentCachedConnectedUsers[i].reference!.path}');
  // }
}*/
/*#

void invalidateHyperbookCache() async {
  hyperbookCacheValid = false;
  //await loadCachedHyperbookLists(currentUser!.reference! );
}
*/

/*#

Future<void> loadCachedHyperbookLists(
  DocumentReference user, {
  bool fromCache = false,
}) async {
  if (hyperbookCacheValid) return;
  hyperbookList.clear();
  cachedHyperbookList.clear();
  //>print('(N13X)${client}');
  appwriteDatabases = Databases(client!);
  //>print('(N13Y)${appwriteDatabases}');
  hyperbookList = await listHyperbookList();
  //>print('(N2Y)${hyperbookList.length}');
  List<ConnectedUsersRecord> connectedUsers = [];

  for (HyperbooksRecord hyperbook in hyperbookList) {
    connectedUsers =
        await listConnectedUsersList(parent: hyperbook.reference, user: null);
    //>print('(N4Z)${connectedUsers}');
    for (ConnectedUsersRecord c in connectedUsers) {
      //>print('(N4AA)${c.user!.path}****${c.reference!.path}');
    }
    ConnectedUsersRecord? firstConnectedUser;
    if ((connectedUsers != null) && (connectedUsers.length > 0)) {
      firstConnectedUser = connectedUsers.first;
    }
    List<ChaptersRecord> chapters = await listChaptersList(
      parent: hyperbook.reference,
    );
    //>print('(N4X)${chapters}');
    cachedHyperbookList.add(
      CachedHyperbook(
        hyperbook,
//        firstConnectedUser,
        connectedUsers,
        chapters,
      ),
    );
    //# setupTutorial();

    //>print('(N71A)${hyperbookList.length}');
  }
  hyperbookCacheValid = true;
  // //>print('(N10)${cachedHyperbookList.first.hyperbook!.title}%%%%${cachedHyperbookList.first.connectedUserList.first.status}');
}
*/

/*
final DocumentReference Ref = DocumentReference(
  path: '',);
final DocumentReference Ref = DocumentReference(
  path: '',);


 */
Future<void> setUserPrefs({
  required Account account,
  List<Color>? colorArray,
}) async {
  //>print('(N55A)${account}****${colorArray}');
  int x = colorArray![0].value;
  //>print('(N55B)${x}');
  final user = await account.get();
  Map<String, int> prefMap = {};
  if (user != null) {
    for (int i = 0; i < colorArray!.length; i++) {
      prefMap['color${i.toString()}'] = colorArray[i].value;
    }
    var response = await account.updatePrefs(prefs: prefMap);
    models.Preferences prefs = await account.getPrefs();
    //>print('(N56)${prefs.data['color0']}****${response.prefs}');
    ;
  }
}

Future<UsersRecord?> appwriteLogin(
    BuildContext context, String email, String password) async {
  models.User? user;
  models.Session? session;
  //>print('(N91A)${email}****${password}');
  try {
    session = await account!.createEmailPasswordSession(
      email: email,
      password: password,
    );
  } on AppwriteException catch (e) {
    //>print('(N91B)${e.type}****${e.message}');
    if (e.message!.startsWith('Creation of a session is prohibited')) {
      //>print('(N91C)${email}****${password}');

      try {
        await appwriteLogout();
      } on AppwriteException catch (e) {
        //>print('(N91D)${e.type}****${e.message}');
        toast(context, 'Error on logging in 1', ToastKind.error);
      }
      //>print('(N91E)${email}****${password}');
      loggedIn = false;
      try {
        session = await account!.createEmailPasswordSession(
          email: email,
          password: password,
        );
      } on AppwriteException catch (e) {
        //>print('(N91F)${e.type}****${e.message}');
        toast(context, 'Error on logging in 2', ToastKind.error);
      }
    }
  }

  try {
    user = await account!.get();
  } on AppwriteException catch (e) {
    //>print('(N91F)${e.type}****${e.message}');
    toast(context, 'Error on logging in 3', ToastKind.error);
  }

  if (user == null) {
    toast(context, 'Error on logging in 4', ToastKind.error);
  }

  //>print('(N91G)${user}');
  //>print('(N91H)${user!.name}++++${user!.$id}');

  //setState(() {
  loggedInUser = user;

  currentUser = await getUser(document: DocumentReference(path: user!.$id));
  print('(N91I)${currentUser}');
  print('(N91J)${currentUser!.reference!.path}');
  print('(N91K)${currentUser!.displayName}');

  if (currentUser != null) {
    if (currentUser!.chapterColorInts != null) {
      //>print('(N91K)${currentUser}');

      FFAppState().chosenColors.clear();
      if (currentUser!.userLevel == kUserLevelNotLoggedIn) {
        //>print('(N91L)${currentUser}');

        String? colorString = await globalSharedPrefs.getString(
            currentUser!.reference!.path! + '.' + kConectedUserColors);
        //>print('(N91LA)${colorString}');

        if ((colorString == null) || (colorString.isEmpty)) {
          //>print('(N91M)${colorString}');

          for (int i = 0; i < currentUser!.chapterColorInts!.length; i++) {
            FFAppState()
                .chosenColors
                .add(Color(currentUser!.chapterColorInts![i]));
          }
        } else {
          List<String> colorStringList = colorString.split(',');
          List<int> colorIntList = [];
          //>print('(N91MA)${colorStringList}');

          for (int i = 0; i < colorStringList.length; i++) {
            //>print('(N91MB)${i}');
            colorIntList.add(int.tryParse(colorStringList[i]) ?? 0);
            if (FFAppState().chosenColors.length < i + 1) {
              FFAppState().chosenColors.add(Color(colorIntList.last));
            } else {
              FFAppState().chosenColors[i] = Color(colorIntList.last);
            }
            //>print('(N91MC)${i}');
          }
          //>print('(N91MD)${FFAppState().chosenColors}');
        }
        //>print('(N91N)${colorString}++++${FFAppState().chosenColors}');
      } else {
        //>print('(N91M)${currentUser}');

        for (int i = 0; i < currentUser!.chapterColorInts!.length; i++) {
          FFAppState()
              .chosenColors
              .add(Color(currentUser!.chapterColorInts![i]));
        }
      }
    }
  }
  //> print(
  //>     '(N91O)${user.$id}****${currentUser!.reference!.path}!!!!${currentUser!.chapterColorInts}');
  currentUserDisplayName = currentUser!.displayName!;
  currentUserEmail = currentUser!.email!;

  /* Timer.periodic(
    Duration(seconds: 10), // Specify the time to repeat the process
    ((timer){
      //>print('(TI1)${timer.isActive}');
      localDB.loadLocalDB(user: currentUser!.reference);
      localDB.dumpLocalDB();

    }),
  ); */

  return currentUser;
  // });
}

Future<void> getCurrentUserDetails() async {
  models.User user = await account!.get();
}

Future<void> appwriteLogout() async {
  await account!.deleteSessions();
}

Future<void> appwritePhoneLogin() async {
  account!.createPhoneVerification();
}

Future<UsersRecord> appwriteCreateAccount(String email, String password) async {
  String id = getRandomNumericString(20);
  models.User user = await account!.create(
    userId: id,
    email: email,
    password: password,
    name: 'Unknown',
  );
  //>print('(N5000)${user}&&&&${user.email}');
  UsersRecord userRecord = await createUser(
    reference: DocumentReference(path: id),
    email: email,
    displayName: 'Unknown',
    createdTime: DateTime.now(),
    phoneNumber: '',
    chapterColorInts: functions.returnDefaultChapterColorsInts(),
    userReference: DocumentReference(path: id),
    id: id,
    userLevel: kUserLevelFree,
    userMessage: 'Welcome to the Hyperbook App',
  );

  //>print('(N5001)${userRecord}****${userRecord.email}');
  //setState(() {
  loggedInUser = user;
  currentUser = await getUser(document: DocumentReference(path: user.$id));
  currentUserDisplayName = currentUser!.displayName!;
  currentUserEmail = currentUser!.email!;
  // });
  //>print('(N5002)${userRecord}****${currentUser}');
  return userRecord;
}

/*
class AuthUserStreamWidget extends StatelessWidget {
  const AuthUserStreamWidget({super.key, required this.builder});

  final WidgetBuilder builder;

  @override
  Widget build(BuildContext context) => StreamBuilder(
        stream: */
/*authenticatedUserStream*/ /*
 null,
        builder: (BuildContext context, _) => builder(context),
      );
}
*/

bool canUserSeeHyperbook(DocumentReference? user, HyperbooksRecord? hyperbook) {
  //>print('(N404A)${hyperbook!.title}####${user}&&&&${hyperbook!.nonMemberRole}');
  // HyperbookType hyperbookType = getHyperbookType(hyperbook!.type);
  if (currentUser!.reference == null) return false;

  // if (hyperbookType.hyperbookVisibleToAllPlusLoggedOut) return true;
  if (hyperbook == null) return false;

//>  print(
  //>     '(N404G)${hyperbook.startChapter!.path}****${currentUser!.reference!.path}');
  if (hyperbook.startChapter!.path == '')
    return false; //hyperbook has been deleted
  // if (hyperbook.moderator!.path == currentUser!.reference!.path) return true;
  String? role = hyperbook.nonMemberRole;
  //>print('(N404P)${role}');
  for (HyperbookLocalDB v in localDB.hyperbooklocalDBList) {
    if (v.hyperbook!.reference!.path == hyperbook.reference!.path) {
      for (ConnectedUsersRecord c in v.connectedUserList) {
        if (c.user!.path == user!.path) {
          role = c.status;
          break;
        }
      }
    }
  }
  //>print('(N404Q)${role}');
  if ((role == null) || (role == '') || (role == kRoleNone)) {
    //>print('(N404R)${role}');
    return false;
  } else {
    if ((role == kRoleObserver) ||
            (role == kRoleReader) ||
            (role == kRoleContributor) ||
            (role == kRoleReviewer) ||
            (role == kRoleEditor) ||
            (role == kRoleModerator) /*||
        (role == kRoleSupervisor)*/
        ) {
      //>print('(N404S)${role}');
      return true;
    } else {
      //>print('(N404T)${role}');
      return false;
    }
  }
}

bool canUserRequestHyperbook(
    DocumentReference? user,
//    List<ReadReferencesRecord>?readreferences,
    HyperbooksRecord? hyperbook) {
  if (canUserSeeHyperbook(user, hyperbook)) {
    if (user!.path == hyperbook!.moderator!.path) {
      return false;
    } else {
      return true;
    }
  } else {
    return false;
  }
}

bool canUserReadHyperbook(
    DocumentReference? user, HyperbooksRecord? hyperbook) {
  //>print('(N4800A)${user}&&&${hyperbook!.title}');
//>  print(
  //>     '(N4800B)${hyperbook!.moderator!.path}****${currentUser!.reference!.path}');
  if (hyperbook!.moderator!.path == currentUser!.reference!.path) return true;
  if (!canUserSeeHyperbook(user, hyperbook)) {
    return false;
  }
  String? role = hyperbook!.nonMemberRole;
  //>print('(N4801A)${role}');
  for (HyperbookLocalDB v in localDB.hyperbooklocalDBList) {
    //>print('(N4801B)${v.hyperbook!.title}~~~~${v.connectedUserList.length}');
    if (v.hyperbook!.reference!.path == hyperbook!.reference!.path) {
      //>print('(N4801C)${v.connectedUserList.length}');
      for (ConnectedUsersRecord c in v.connectedUserList) {
        //>   print(
        //>     '(N4801D)${v.hyperbook!.reference}&&&${c}????${c.displayName}ÄÄÄÄ${c.user}');
        if (c.user!.path == user!.path) {
          //>print('(N4801E)${c.status}');
          role = c.status;
          break;
        }
      }
    }
  }
  //>print('(N4802)${role}');
  if ((role == null) || (role == '') || (role == kRoleNone)) {
    //>print('(N4803)${role}');
    return false;
  } else {
    if ((role == kRoleReader) ||
            (role == kRoleContributor) ||
            (role == kRoleReviewer) ||
            (role == kRoleEditor) ||
            (role == kRoleAuthor) ||
            (role == kRoleModerator) /*||
        (role == kRoleSupervisor)*/
        ) {
      //>print('(N804)${role}');
      return true;
    } else {
      //>print('(N4805)${role}');
      return false;
    }
  }
}

bool canUserReadChapter({
  DocumentReference? user,
  /*# CachedHyperbook? cachedHyperbook,*/
  HyperbooksRecord? hyperbook,
  DocumentReference? chapter,
  // DocumentReference? chapterAuthor,
  // double? chapterXCoord,
  // double? chapterYCoord
}) {
  //%//>print('(N408A)${user}#####${visibleHyperbook!.hyperbook}???????${chapter}');
  //HyperbookType hyperbookType =
  //    getHyperbookType(cachedHyperbook!.hyperbook!.type);
//  if (user == null) return hyperbookType.hyperbookVisibleToAllPlusLoggedOut;
  if (chapter == null) {
    return false;
  }
  ChaptersRecord? chapterRecord =
      localDB.getChapterRecordFromWorkingList(chapter);
  if (chapterRecord == null) {
    return false;
  }
  DocumentReference? chapterAuthor = chapterRecord.author;
  if (/*#cachedHyperbook!.*/ hyperbook == null) return false;
  if (!canUserReadHyperbook(user, /*cachedHyperbook!.*/ hyperbook))
    return false;
  if (/*#cachedHyperbook!.*/ hyperbook.moderator == user) return true;
  if (chapterAuthor == user) return true;
  return true;
}

bool canUserWriteChapter({
  DocumentReference? user,
  /*#CachedHyperbook? cachedHyperbook,*/
  HyperbooksRecord? hyperbook,
  DocumentReference? chapter,
  // DocumentReference? chapterAuthor,
  // double? chapterXCoord,
  // double? chapterYCoord,
}) {
  if (user == null) return false;
  if (!canUserReadHyperbook(user, /*cachedHyperbook!.*/ hyperbook))
    return false;
  if (/*cachedHyperbook.*/ hyperbook!.moderator == user) return true;
  if (chapter == null) {
    return false;
  }
  ChaptersRecord? chapterRecord =
      localDB.getChapterRecordFromWorkingList(chapter);
  if (chapterRecord == null) {
    return false;
  }
  DocumentReference? chapterAuthor = chapterRecord.author;
  if (chapterAuthor!.path == user.path) return true;
  bool foundConnectedUser = false;
  String? role = /*cachedHyperbook.*/ hyperbook.nonMemberRole;
  for (HyperbookLocalDB v
      in /*cachedHyperbookList*/ localDB.hyperbooklocalDBList) {
    if (v.hyperbook!.reference!.path ==
        /*cachedHyperbook.*/ hyperbook!.reference!.path) {
      for (ConnectedUsersRecord c in v.connectedUserList) {
        if (c.user!.path == user.path) {
          role = c.status;
          break;
        }
      }
    }
  }
  if ((role == null) || (role == '')) {
    return false;
  } else {
    if ((role == kRoleContributor) || (role == kRoleEditor)) {
      return true;
    } else {
      return false;
    }
  }
}

bool canUserDeleteChapter({
  required DocumentReference? user,
  //# required CachedHyperbook? visibleHyperbook,
  required HyperbookLocalDB hyperbookLocalDB,
  required DocumentReference? chapter,
  // required DocumentReference? chapterAuthor,
  // required double? chapterXCoord,
  // required double? chapterYCoord
}) {
  //>print('(N408)${user}++++${chapter}');
  if (user == null) return false;
  if (hyperbookLocalDB!.hyperbook!.moderator!.path == user.path) return true;
  if (chapter == null) {
    return false;
  }
  ChaptersRecord? chapterRecord =
      localDB.getChapterRecordFromWorkingList(chapter);
  if (chapterRecord == null) {
    return false;
  }
  DocumentReference? chapterAuthor = chapterRecord.author;
  if (chapterAuthor!.path == user.path) return true;
  return false;
}

(List<DocumentReference> chapterList, List<DocumentReference> connectedUserList)
    getCachedChapterListConnectedUserListFromHyperbook(
        {required DocumentReference hyperbook}) {
  for (HyperbookLocalDB c in localDB.hyperbooklocalDBList) {
    if (c.hyperbook!.reference!.path == hyperbook.path) {
      List<DocumentReference> cL = [];
      List<DocumentReference> cCU = [];
      for (ChaptersRecord cR in c.chapterList) {
        cL.add(cR.reference!);
      }
      for (ConnectedUsersRecord cUR in c.connectedUserList) {
        cCU.add(cUR.reference!);
      }
      return (cL, cCU);
    }
  }
  return ([], []);
}
/*#

ConnectedUsersRecord? getCurrentConnectedUser(DocumentReference hyperbook) {
  setCachedConnectedUsersList(hyperbook);
  for (int i = 0;
      i <
          cachedHyperbookList[currentCachedHyperbookIndex!]
              .connectedUserList
              .length;
      i++) {
    print(
        '(N3800)${cachedHyperbookList[currentCachedHyperbookIndex!].connectedUserList[i].user!.path}');
    if (cachedHyperbookList[currentCachedHyperbookIndex!]
            .connectedUserList[i]
            .user!
            .path ==
        currentUser!.reference) {
      return cachedHyperbookList[currentCachedHyperbookIndex!]
          .connectedUserList[i];
    }
  }
  return null;
}
*/
/*#

int? getCurrentConnectedUserIndex(DocumentReference hyperbook) {
  setCachedConnectedUsersList(hyperbook);
  //>print('(N3801A)${currentCachedConnectedUsers.length}');
  for (int i = 0;
      i <
          cachedHyperbookList[currentCachedHyperbookIndex!]
              .connectedUserList
              .length;
      i++) {
    print(
        '(N3801B)${currentCachedConnectedUsers[i].user!.path}++++${currentUser!.reference!.path}');
    if (cachedHyperbookList[currentCachedHyperbookIndex!]
            .connectedUserList[i]
            .user!
            .path ==
        currentUser!.reference!.path) {
      return i;
    }
  }
}
*/
/*#
Future<int?> getCurrentConnectedUserIndexOrCreate(
    DocumentReference hyperbook) async {
  int? index = getCurrentConnectedUserIndex(hyperbook);
  //>print('(CC1)${index}');
  if (index != null) {
    return index;
  } else {
    String? status;
    for (int i = 0; i < cachedHyperbookList.length; i++) {
      print(
          '(CC2)${i}****${cachedHyperbookList[i].hyperbook!.reference!.path}££££${hyperbook.path}');
      if (cachedHyperbookList[i].hyperbook!.reference!.path == hyperbook.path) {
        status = cachedHyperbookList[i].hyperbook!.nonMemberRole;
        index = i;
        break;
      }
    }
    //>print('(CC3)${index}****${status}');
    if ((index != null) && (status != kRoleNone)) {
      await createConnectedUser(
          user: currentUser!.reference,
          status: status,
          displayName: currentUser!.displayName,
          requesting: '',
          parent: hyperbook,
          nodeSize: kDefaultNodeSize);
      return index;
    }
  }
  return null;
}*/
/*#
void setCachedConnectedUsersList(DocumentReference hyperbook) {
  //>print('(N3212)${cachedHyperbookList.length}');
  for (CachedHyperbook v in cachedHyperbookList) {
    if (v.hyperbook!.reference!.path == hyperbook.path) {
      cachedHyperbookList[currentCachedHyperbookIndex!]
          .connectedUserList
          .clear();
      for (int i = 0; i < v.connectedUserList.length; i++) {
        cachedHyperbookList[currentCachedHyperbookIndex!]
            .connectedUserList
            .add(v.connectedUserList[i]);
      }
      currentCachedConnectedUsers = v.connectedUserList;
      print(
          '(N3210)${cachedHyperbookList[currentCachedHyperbookIndex!].connectedUserList.length}');
      for (int i = 0;
          i <
              cachedHyperbookList[currentCachedHyperbookIndex!]
                  .connectedUserList
                  .length;
          i++) {
        print(
            '(N3211)${i}++++${cachedHyperbookList[currentCachedHyperbookIndex!].connectedUserList[i].reference!.path}');
      }
      break;
    }
  }
}*/

/*
void setCachedHyperbookAndChapterListNotAsync(
    DocumentReference hyperbook) async {
  //>print('(SU30)${hyperbook.path}++++${cachedHyperbookList.length}');
  for (int i = 0; i < cachedHyperbookList.length; i++) {
    var v = cachedHyperbookList[i];
    if (v.hyperbook!.reference!.path == hyperbook.path) {
      //>print('(SU31)${hyperbook.path}');
      currentCachedHyperbookIndex = i;
      await setCachedChapterList(hyperbook);
      cachedHyperbookList[currentCachedHyperbookIndex!].chapterList.clear();
      for (int j = 0; j < cachedHyperbookList[i].chapterList.length; j++) {
        cachedHyperbookList[currentCachedHyperbookIndex!]
            .chapterList
            .add(cachedHyperbookList[i].chapterList[j]);
        //>print('(SU50)${cachedHyperbookList[i].chapterList[j].title}');
      }
      break;
    }
  }
}
*/
/*

int? getCurrentHyperbookIndex(DocumentReference hyperbook) {
  for (int i = 0; i < cachedHyperbookList.length; i++) {
    var v = cachedHyperbookList[i];
    if (v.hyperbook!.reference!.path == hyperbook.path) {
      //>print('(SU61)${i}++++${hyperbook.path}');
      return i;
    }
  }
  return null;
}
*/
/*
Future<void> setCachedHyperbookAndChapterList(
    DocumentReference hyperbook) async {
  //>print('(SU30)${hyperbook.path}++++${cachedHyperbookList.length}');
  for (int i = 0; i < cachedHyperbookList.length; i++) {
    var v = cachedHyperbookList[i];
    if (v.hyperbook!.reference!.path == hyperbook.path) {
      //>print('(SU31)${hyperbook.path}');
      currentCachedHyperbookIndex = i;
      await setCachedChapterList(hyperbook);
      cachedHyperbookList[currentCachedHyperbookIndex!].chapterList =
          cachedHyperbookList[i].chapterList;
      break;
    }
  }
}*/
/*

Future<void> setCachedChapterList(DocumentReference hyperbook) async {
  currentCachedChapterList = await listChaptersList(parent: hyperbook);
}
*/

bool canUserCommentChapter({
  DocumentReference? user,
  HyperbookLocalDB? hyperbookLocalDB,
  DocumentReference? chapter,
  // DocumentReference? chapterAuthor,
  // double? chapterXCoord,
  // double? chapterYCoord
}) {
  //>print('(N408A)${user}}######${hyperbookLocalDB}???????${chapter}');
  bool foundConnectedUser = false;
  int? connectedUserIndex;
  for (int i = 0; i < hyperbookLocalDB!.connectedUserList.length; i++) {
    if (hyperbookLocalDB.connectedUserList[i].user!.path == user!.path) {
      connectedUserIndex = i;
      break;
    }
  }
  //>print('(N408B)${connectedUserIndex}');
  if (connectedUserIndex == null) return false;
  bool canRead = canUserReadChapter(
    user: user,
    hyperbook: hyperbookLocalDB.hyperbook,
    chapter: chapter,
    // chapterAuthor: chapterAuthor,
    // chapterXCoord: chapterXCoord,
    // chapterYCoord: chapterYCoord,
  );
  //>print('(N408C)${canRead}');
  if (!canRead) {
    return false;
  }
  //>print('(N408D)${canRead}');
  ConnectedUsersRecord c =
      hyperbookLocalDB.connectedUserList[connectedUserIndex];
  //>print('(N408E)${c.status}++++${c.reference!.path}');
  if ((c.status == kRoleReviewer) ||
          (c.status == kRoleContributor) ||
          (c.status == kRoleAuthor) ||
          (c.status ==
              kRoleModerator) /*||
      (c.status == kRoleSupervisor)*/
      ) {
    return true;
  }
  return false;
}

HyperbooksRecord? getHyperbookRecordFromCache(
    {required DocumentReference? hyperbook}) {
  for (HyperbookLocalDB h in localDB.hyperbooklocalDBList) {
    if (h.hyperbook!.reference!.path == hyperbook!.path) {
      return h.hyperbook;
    }
  }
  return null;
}

ChaptersRecord? getChapterFromCache(
    DocumentReference cRef, DocumentReference hRef) {
  for (HyperbookLocalDB h in localDB.hyperbooklocalDBList) {
    if (h.hyperbook!.reference!.path == hRef!.path) {
      for (ChaptersRecord c in h.chapterList) {
        if (cRef.path == c.reference!.path) {
          return c;
        }
      }
    }
  }
  return null;
}

/*
int? getCurrentCachedHyperbookIndex({required DocumentReference hyperbook}) {
  //>print('(GC1)${hyperbook}');
  //>print('(GC2)${hyperbook!.path}>>>>${localDB.hyperbooklocalDBList.length}');
  for (int i = 0; i < localDB.hyperbooklocalDBList.length; i++) {
    //>print('(GC3)${i}&&&&${localDB.hyperbooklocalDBList[i].hyperbook!.reference!.path}');
    if (localDB.hyperbooklocalDBList[i].hyperbook!.reference!.path == hyperbook.path) {
      return i;
    }
  }
  return null;
}
*/

/*
void setCurrentCachedChapterIndex({required DocumentReference chapter}) {
  // currentCachedHyperbookIndex =
  //     getCurrentCachedHyperbookIndex(hyperbook: hyperbook!);
  for (int i = 0;
      i < localDB.hyperbooklocalDBList[localDB.workingHyperbookIndex!].chapterList.length;
      i++) {
    print(
        '(NC17XX)${localDB.hyperbooklocalDBList[localDB.workingHyperbookIndex!].chapterList.length}####${i}....${cachedHyperbookList[currentCachedHyperbookIndex!].chapterList[i].reference!.path}____${chapter.path}');
    if (localDB.hyperbooklocalDBList[localDB.workingHyperbookIndex!]
            .chapterList[i]
            .reference!
            .path ==
        chapter.path) {
      localDB.workingHyperbookIndex = i;
      return;
    }
  }
  print(
      '(NC17XY)${chapter.path}++++${cachedHyperbookList[currentCachedHyperbookIndex!].chapterList.length}____${cachedHyperbookList[currentCachedHyperbookIndex!].chapterList.last.reference!.path}');
  currentCachedChapterIndex = null;
}
*/
/*

void setCurrentCachedReadReferenceIndex(
    {required DocumentReference readReference}) {
  for (int i = 0;
      i <
          cachedHyperbookList[currentCachedHyperbookIndex!]
              .readReferenceList
              .length;
      i++) {
    if (cachedHyperbookList[currentCachedHyperbookIndex!]
            .readReferenceList[i]
            .reference!
            .path ==
        readReference.path) {
      currentCachedReadReferenceIndex = i;
      return;
    }
  }
  print(
      '(NC17XB)${readReference.path}++++${cachedHyperbookList[currentCachedHyperbookIndex!].readReferenceList.length}');
  currentCachedReadReferenceIndex = null;
}
*/

DocumentReference? getReadReferenceFromChapter({
  required DocumentReference? chapter,
  required DocumentReference? user,
}) {
  //> print(
  //>     '(GRR1)${chapter!.path}++++${user!.path}>>>>${localDB.hyperbooklocalDBList[localDB.workingHyperbookIndex!].readReferenceList.length}');
  for (int i = 0;
      i <
          localDB.hyperbooklocalDBList[localDB.workingHyperbookIndex!]
              .readReferenceList.length;
      i++) {
    //>   print(
    //>       '(GRR10)${chapter!.path}++++${user!.path}>>>>${i}@@@@${localDB.hyperbooklocalDBList[localDB.workingHyperbookIndex!].readReferenceList[i]}');
    if ((localDB.hyperbooklocalDBList[localDB.workingHyperbookIndex!]
                .readReferenceList[i].chapter!.path ==
            chapter!.path) &&
        (localDB.hyperbooklocalDBList[localDB.workingHyperbookIndex!]
                .readReferenceList[i].parent!.path ==
            user!.path)) {
      return localDB.hyperbooklocalDBList[localDB.workingHyperbookIndex!]
          .readReferenceList[i].reference;
    }
  }
  /* ChaptersRecord c = localDB.getWorkingChapter()!;
  DocumentReference rr = await localDB.createLocalDBReadReference(
      chapter: chapter,
      hyperbook: localDB.getWorkingHyperbook().reference,
      readStateIndex: kNotVisitedIndex,
      xCoord: c.xCoord,
      yCoord: c.yCoord,
      parent: currentUser!.reference);*/
  return null;
}
/*
ReadReferencesRecord? getCachedReadReference({
  required DocumentReference? readReference,
}) {
  print(
      '(GRR100)${readReference!.path}>>>>${localDB.hyperbooklocalDBList[localDB.workingHyperbookIndex!!].readReferenceList.length}');
  for (int i = 0;
      i <
          localDB.hyperbooklocalDBList[localDB.workingHyperbookIndex!]
              .readReferenceList.length;
      i++) {
    // print(
    //     '(GRR11)${chapter!.path}++++${user!.path}>>>>${currentCachedReadReferenceList[i].chapter!.path}@@@@${currentCachedReadReferenceList[i].parent!.path}');
    if (localDB.hyperbooklocalDBList[localDB.workingHyperbookIndex!]
            .readReferenceList[i].reference!.path ==
        readReference.path) {
      return localDB.hyperbooklocalDBList[localDB.workingHyperbookIndex!]
          .readReferenceList[i];
    }
  }
  return null;
}
*/

Future<ReadReferencesRecord?> getReadReferenceFromChapterOrCreate({
  required DocumentReference? chapter,
  required DocumentReference? user,
  required DocumentReference? hyperbook,
  required double chapxCoord,
  required double chapyCoord,
}) async {
  for (int i = 0;
      i <
          localDB.hyperbooklocalDBList[localDB.workingHyperbookIndex!]
              .readReferenceList.length;
      i++) {
    if ((localDB.hyperbooklocalDBList[localDB.workingHyperbookIndex!]
                .readReferenceList[i].chapter!.path ==
            chapter!.path) &&
        (localDB.hyperbooklocalDBList[localDB.workingHyperbookIndex!]
                .readReferenceList[i].parent!.path ==
            user!.path)) {
      return localDB.hyperbooklocalDBList[localDB.workingHyperbookIndex!]
          .readReferenceList[i];
    }
  }
  //>print('(NY0)');
  return await createReadReferenceX(
      chapter: chapter,
      hyperbook: hyperbook,
      readStateIndex: kNotVisitedIndex,
      xCoord: chapxCoord,
      yCoord: chapyCoord,
      parent: currentUser!.reference);
}
/*#

void addConnectedUserToCachedHyperbookList({
  DocumentReference? hyperbook,
  ConnectedUsersRecord? connectedUser,
}) {
  int? i = getCurrentCachedHyperbookIndex(hyperbook: hyperbook!);
  //>print('(NY1)${i}');
  if (i != null) {
    cachedHyperbookList[i].connectedUserList.add(connectedUser!);
    print(
        '(NY2)${connectedUser.reference!.path}****${cachedHyperbookList[i].connectedUserList.length}');
  }
}
*/

Storage storage = Storage(client!);

Future<void> createBackupStorageFile(
    {required HyperbooksRecord? hyperbook,
    required String? body,
    required int? versionNumber}) async {
  // final DateTime now = DateTime.now();
  // final DateFormat formatter = DateFormat('yyyyMMddkkmms');
  // final String formattedDate = formatter.format(now);
  //>print('(XY3)${hyperbook!.title!.length}&&&&${hyperbook!.title!}++++${body}');
  // final int titleLength = hyperbook.title!.length;
  // final int versionNumberLength = versionNumber!.toString().length;
  // final String limitedTitle = ((titleLength + versionNumberLength) < 10)
  //     ? hyperbook.title!
  //     : hyperbook.title!.substring(0, (9 - versionNumberLength));
  final String expandedFilename =
      hyperbook!.reference!.path! + '-' + versionNumber.toString() + '.json';
  //>print('(XY3)${versionNumber}++++${expandedFilename}');
  models.File result = await storage.createFile(
    bucketId: backupStorageRef.path!,
    fileId: expandedFilename,
    file: InputFile.fromBytes(
        bytes: utf8.encode(body!), filename: expandedFilename),
  );
  //>print('(XY5)${currentUser!.reference!.path!}++++${result}');
}

Future<String?> createStorageImageFile({
  required DocumentReference? chapter,
  required DocumentReference? user,
  required String? path,
  required String? name,
  required Uint8List bytes,
}) async {
  final DateTime now = DateTime.now();
  final DateFormat formatter = DateFormat('yyyyMMddkkmms');
  String randomFileNumber = getRandomNumericString(15);
  // List<String> splitFilename = name!.split('.');
  // final String preffix = splitFilename.first;
  // final String suffix = splitFilename.last;
  final String truncatedName =
      (name!.length > 15) ? name.substring(0, 15) : name;
  final String fileId =
      chapter!.path! + kStorageFilenameSpitString + randomFileNumber;
  final String storageFilename =
      chapter.path! + kStorageFilenameSpitString + truncatedName;
  //>print('(QE30)${fileId}++++${storageFilename}');

  models.File result = await storage.createFile(
    bucketId: imageStorageRef.path!,
    fileId: fileId,
    file: InputFile.fromBytes(bytes: bytes, filename: storageFilename),
  );
  var file =
      await storage.getFile(bucketId: imageStorageRef.path!, fileId: fileId);
  //String url = file.
  //>print('(IS1)${file.toString()}++++${result.name}@@@@${file.name}~~~~');

  const String head = imageFilenameHead;
  final b_id = imageStorageRef.path!;
  final f_id = fileId;
  final p_id = project;
  final String url =
      '${head}/${b_id}/files/${f_id}/preview?project=${p_id}&mode=admin';
  //>print('(IS2)${head}££££${url}????');

  return url;
}

Future<String?> getStorageFileDownload({
  models.File? file,
}) async {
  Uint8List bytes = await storage.getFileDownload(
    bucketId: backupStorageRef.path!,
    fileId: file!.$id,
  );
  String s = utf8.decode(bytes);
  //>print('(XY30)${file!.$id}++++${bytes.length}****${s}');
  return s;
}

Future<String?> readStorageFile(
    {required DocumentReference? user,
    required String? hyperbookTitle,
    required int? versionNumber}) async {
  String expandedFilename = user!.path! +
      '_' +
      hyperbookTitle! +
      '-' +
      versionNumber.toString() +
      '.json';
  Uint8List bytes = await storage.getFileDownload(
    bucketId: backupStorageRef.path!,
    fileId: expandedFilename,
  );
  String s = utf8.decode(bytes);
  //>print('(XY10)${expandedFilename}++++${bytes.length}****${s}');
  return s;
}

Future<models.FileList> listStorageFiles({String? bucketId}) async {
  //>print('(XY6)${bucketId}');
  models.FileList fileList = models.FileList(total: 0, files: []);
  try {
    fileList = await storage.listFiles(bucketId: bucketId!, queries: [
      Query.limit(1000),
    ]);
    //>print('(XY7)${fileList.files.length}');
    if (fileList.files.length < 1) {
      for (models.File file in fileList.files) {
        String filename = file.name;
        //>print('(XY8)${filename}');
      }
    }
  } catch (e) {
    //>print('(XY9)${e.toString()}');
  }
  return fileList;
}

Future<void> deleteImagesInChapter({
  required DocumentReference chapter,
}) async {
  //>print('(MI5)${chapter.path}');
  models.FileList fileList = await storage.listFiles(
    bucketId: imageStorageRef.path!, // bucketId
    queries: [
      Query.contains("name", [chapter.path])
    ], // queries (optional)
  );
  for (models.File f in fileList.files) {
    //>  print(
    //>      '(MI6)${imageStorageRef.path!}~~~~${f.name}++++${f.signature}&&&&${f.$id}');
    storage.deleteFile(bucketId: imageStorageRef.path!, fileId: f.$id);
  }
}

setupTutorialUser(BuildContext context) async {
  // BaseAuthUser? user =
  //   await authManager.signInWithEmail(
  //       context,'info@hyperbook.co.uk', '244891'
  //   );
  UsersRecord? user;

  try {
    /*  user = await appwriteLogin(
      context,
      'info@hyperbook.co.uk',
      '244891244891',
    );
  */
    user = await appwriteLogin(context, 'info@hyperbook.co.uk', '244891244891');
  } catch (e) {
    //>print('(TU1)${e}');
    toast(context, 'Cannot setup guest user', ToastKind.error);
  }

  loggedIn = true;
  localDB.hyperbooklocalDBValid = false;
  await localDB.loadLocalDB(user: currentUser!.reference);
  await localDB.dumpLocalDB();

  //# hyperbookCacheValid = false;
  //# coonectedUsersCacheValid = false;
  //>print('(TU2A)${user}++++${loggedInUser!.email}????${currentUser}');
  /*# await loadCachedHyperbookLists(
      DocumentReference(path: loggedInUser!.$id) */ /*, fromCache: false*/ /*);*/
  // await setCurrentReadReferences();
//> print(
//>      '(TU2B)${currentUser!.displayName}____${currentUser!.userMessage}>>>>${localDB.workingHyperbookIndex}¬¬¬¬${user}++++${loggedInUser!.$id}@@@@${localDB.hyperbooklocalDBList.length}');

  /* FFAppState().chosenColors[0] = Colors.grey;
    FFAppState().chosenColors[1] = Colors.green;
    FFAppState().chosenColors[2] = Colors.blueGrey;
    FFAppState().chosenColors[3] = Colors.blue;
    FFAppState().chosenColors[4] = Colors.yellow;
    FFAppState().chosenColors[5] = Colors.brown;
*/
  await actions.setupUserOnLogin(
      context, currentUser!.chapterColorInts!.toList() ?? <int>[]);
  // .toList(),
  // );
  //> print(
  //>     '(TU3)${currentUser!.email}++++${loggedInUser!.$id}@@@@${localDB.hyperbooklocalDBList.length}');

  if (kIsWeb) {
    String? message = currentUser!.userMessage;
    bool showMessage = ((message != null) && (message != ''));
    print('(RW1)${message}....${showMessage}````${versionNumber}');
    if (showMessage) {
      List<String> splitMessage = message.split(kMessageSpitCharacter);
      if (message.contains(kMessageSpitCharacter)) {
        int? versiontoUpgradeTo = int.tryParse(splitMessage[1]);
        print('(RW2)${versiontoUpgradeTo}');
        if (versiontoUpgradeTo != null) {
          if (versionNumber < versiontoUpgradeTo) {
            await html.window.caches!.delete('flutter-app-manifest');
            await html.window.caches!.delete('flutter-app-cache');
            html.window.location.reload();
          }
        }
      }
    }
  }
}

Widget insertOutstandingRequestsButton(BuildContext context) {
  bool iHaveRequests = false;
  List<DocumentReference> hyperbookListRequesting = [];
  for (HyperbookLocalDB v in localDB.hyperbooklocalDBList) {
    //>print('(RO2)${v.hyperbook!.title}');
    //>print('(RO3)${v.connectedUserList!.length}////${v.connectedUserList}');
    for (ConnectedUsersRecord c in v.connectedUserList!) {
      //>print('(RO4)${c.status}%%%${c.requesting}¤¤¤¤${c}');
      if ((c.requesting != '') &&
          (v.hyperbook!.moderator!.path == currentUser!.reference!.path)) {
        iHaveRequests = true;
        hyperbookListRequesting.add(v.hyperbook!.reference!);
        break;
      }
    }
  }
  if (!iHaveRequests) {
    return Container();
  } else {
    return SizedBox(
      width: 40,
      height: 40,
      child: FlutterFlowIconButton(
        enabled: true,
        fillColor: Colors.yellow,
        tooltipMessage: 'Requests outstanding',
        borderColor: Colors.black,
        borderRadius: 30,
        borderWidth: 1,
        buttonSize: 60,
        icon: kIconRequestsOutstanding,
        onPressed: () {
          // context.goNamedAuth('hyperbook_display', context.mounted);
          Navigator.push(
              context,
              PageTransition(
                type: kStandardPageTransitionType,
                duration: kStandardTransitionTime,
                reverseDuration: kStandardReverseTransitionTime,
                child: HyperbookDisplayWidget(),
              ));
        },
      ),
    );
  }
}

/*
PayPalClient({
required this.clientId,
required this.secret,
this.sandbox = true,
http.Client? httpClient,
}) : _http = httpClient ?? http.Client();
*/
