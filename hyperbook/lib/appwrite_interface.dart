//import 'dart:js_interop';

import 'package:flutter/material.dart';
import 'package:appwrite/appwrite.dart';
import 'package:appwrite/models.dart' as models;
import 'dart:math';
import 'package:date_format/date_format.dart';
import '/flutter_flow/custom_functions.dart' as functions;

import 'app_state.dart';
import 'custom_code/widgets/get_hyperbooks.dart';
import 'custom_code/widgets/permissions.dart';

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

const endpoint = 'http://intelvid.co.uk:82/v1';
const project = '67cd5b6e000fe41c331e';
final DocumentReference databaseRef = DocumentReference(
  path: '67cd5e2c0011a37a550c',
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

/*
//Appwrite cloud
const endpoint = 'https://intelvid.co.uk:83/v1';
const project = '67de63e50016722dfea7';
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

RealtimeSubscription? hyperbookDisplaySubscription;
RealtimeSubscription? hyperbookEditSubscription;
RealtimeSubscription? chapterChapterSubscription;
RealtimeSubscription? chapterReadReferenceSubscription;
// RealtimeSubscription? drawMapPageChapterSubscription;
// RealtimeSubscription? drawMapPageReadReferenceSubscription;

const databaseId = 'default';
const bucketId = 'testBucket';
const collectionId = 'usernames';

const double kPhonewWidthThreashold = 650;
const double kIntroductionChapterXCoord = 50.1;
const double kIntroductionChapterYCoord = 50.2;
const double kMinRandomXCoord = 20;
const double kMinRandomYCoord = 20;
const double kMaxRandomXCoord = 300;
const double kMaxRandomYCoord = 300;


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

DocumentReference? _currentHyperbook;
DocumentReference? get currentHyperbook => _currentHyperbook;
set currentHyperbook(DocumentReference? value) {
  _currentHyperbook = value;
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
  client = Client().setEndpoint(endpoint).setProject(project);
  account = Account(client!);
}

/*
Client client = Client();
client
    .setEndpoint('https://intelvid.co.uk:83/v1')
.setProject('67de63e50016722dfea7')
    .setSelfSigned(status: true); // For self signed certificates, only use for development;
*/

class DocumentReference {
  final String? path;

  DocumentReference({this.path = '0'});
}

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
}

class ConnectedUsersRecord {
  DocumentReference? reference;
  DocumentReference? user;
  String? status;
  String? displayName;
  String? requesting;
  DocumentReference? parent;
  ConnectedUsersRecord({
    this.reference,
    this.user,
    this.status,
    this.displayName,
    this.requesting,
    this.parent,
  });
}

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
}

class UsersRecord {
  DocumentReference? reference;
  String? email;
  String? displayName;
  DateTime? createdTime;
  String? phoneNumber;
  List<int>? chapterColorInts;
  DocumentReference? userReference;

  UsersRecord({
    this.reference,
    this.email,
    this.displayName,
    this.createdTime,
    this.phoneNumber,
    this.chapterColorInts,
    this.userReference,
  });
}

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
}

List<HyperbooksRecord> hyperbookList = [];

class CachedHyperbook {
  HyperbooksRecord? hyperbook;
  // ConnectedUsersRecord? connectedUser;
  List<ConnectedUsersRecord> connectedUserList = [];
  List<ChaptersRecord> chapterList = [];
  CachedHyperbook(
    HyperbooksRecord? hyperbook1,
    ConnectedUsersRecord? connectedUser1,
    List<ConnectedUsersRecord> connectedUserList1,
    List<ChaptersRecord> chapterList1,
  ) {
    this.hyperbook = hyperbook1;
    // this.connectedUser = connectedUser1;
    this.connectedUserList.clear;
    for (ConnectedUsersRecord c in connectedUserList1) {
      this.connectedUserList.add(c);
    }
    for (ChaptersRecord c in chapterList1) {
      this.chapterList.add(c);
    }
    //%print(
    //  '(N2080)${this.hyperbook!.title}¤¤¤¤${this.connectedUserList.length}');
  }
}

Future<models.Document> createDocument(
    {required DocumentReference? collection,
    required Map? data,
    String id = ''}) async {
  if (id == '') {
    id = ID.unique();
  }
  appwriteDatabases = Databases(client!);
  print('(N100A)${id}////${data}::::${collection!.path}');
  models.Document doc = await appwriteDatabases!.createDocument(
    databaseId: databaseRef.path!,
    collectionId: collection!.path!,
    documentId: id,
    data: data!,
  );
  print('(N100B)${doc}');
  return doc;
}

Future<models.DocumentList> listDocuments({
  DocumentReference? collection,
}) async {
  appwriteDatabases = Databases(client!);
  print('(N11A)${appwriteDatabases}////${collection}');
  models.DocumentList docs = await appwriteDatabases!.listDocuments(
    databaseId: databaseRef.path!,
    collectionId: collection!.path!,
  );
  print('(N11A)${docs}');
  return docs;
}

Future<models.Document> getDocument({
  DocumentReference? collection,
  DocumentReference? document,
}) async {
  appwriteDatabases = Databases(client!);
  print(
      '(N2011A)${appwriteDatabases!.client}////${collection!.path}++++${document!.path}');
  models.Document doc = await appwriteDatabases!.getDocument(
    databaseId: databaseRef.path!,
    collectionId: collection!.path!,
    documentId: document!.path!,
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
  print('(N2011C)${data}////${collection!.path}++++${document!.path}');
  models.Document doc = await appwriteDatabases!.updateDocument(
    databaseId: databaseRef.path!,
    collectionId: collection!.path!,
    documentId: document!.path!,
    data: data,
  );
  print('(N2021D)${document.path}');
  return;
}

Future<void> deleteDocument({
  required DocumentReference? collection,
  required DocumentReference? document,
}) async {
  appwriteDatabases = Databases(client!);
  print('(ND4)${collection!.path}++++${document!.path}');
  await appwriteDatabases!.deleteDocument(
    databaseId: databaseRef.path!,
    collectionId: collection!.path!,
    documentId: document!.path!,
  );
  print('(ND5)');
  return;
}

Future<models.DocumentList> listDocumentsWithOneQueryDocumentReference({
  DocumentReference? collection,
  String attribute = '',
  DocumentReference? value,
}) async {
  appwriteDatabases = Databases(client!);
  models.DocumentList docs = models.DocumentList(total: 0, documents: []);
  print(
    '(N7A)${attribute}&&&&${value!.path}////${databaseRef.path}ÅÅÅÅ${collection!.path}',
  );
  print('(N7Z)${appwriteDatabases}>>>>${collection}<<<<${value}');
  try {
    docs = await appwriteDatabases!.listDocuments(
      databaseId: databaseRef.path!,
      collectionId: collection!.path!,
      queries: [Query.equal(attribute, value!.path)],
    );
  } /*on AppwriteException */ catch (e) {
    //  print('(N8A)${e.message}&&&&${e.code}====${e.code}');
    print('(N8B)${e}');
  }
  print('(N9)${appwriteDatabases}>>>>${collection}<<<<${value}');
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
  print(
    '(NY10)${attribute1}&&&&${value1!.path}////${databaseRef.path}ÅÅÅÅ${collection!.path}',
  );
  print('(NY11)${appwriteDatabases}>>>>${collection}<<<<${value1}');
  try {
    docs = await appwriteDatabases!.listDocuments(
      databaseId: databaseRef.path!,
      collectionId: collection!.path!,
      queries: [Query.equal(attribute1, value1!.path),
        Query.equal(attribute2, value2!.path)],
    );
  } /*on AppwriteException */ catch (e) {
    //  print('(N8A)${e.message}&&&&${e.code}====${e.code}');
    print('(NY12${e}');
  }
  print('(NY13)${docs.documents.length}>>>>${docs.documents}<<<<${docs.total}');
  return docs;
}

Future<models.DocumentList> listDocumentsWithOneQueryString({
  DocumentReference? collection,
  String attribute = '',
  String? value,
}) async {
  appwriteDatabases = Databases(client!);
  models.DocumentList? docs;
  print(
    '(N207A)${attribute}&&&&${value}////${databaseRef.path}ÅÅÅÅ${collection!.path}',
  );
  print('(N7Z)${appwriteDatabases}>>>>${collection}<<<<${value}');
  try {
    docs = await appwriteDatabases!.listDocuments(
      databaseId: databaseRef.path!,
      collectionId: collection.path!,
      queries: [Query.equal(attribute, value!)],
    );
  } /*on AppwriteException */ catch (e) {
    //  print('(N8A)${e.message}&&&&${e.code}====${e.code}');
    print('(N208B)${e}');
  }
  print('(N2009)${appwriteDatabases}>>>>${collection}<<<<${value}');
  return docs!;
}

Future<HyperbooksRecord> createHyperbook({
  required DocumentReference? moderator,
  required String? title,
  required String? blurb,
  required DocumentReference? startChapter,
  required String? nonMemberRole,
  required String? moderatorDisplayName,
}) async {
  models.Document doc = await createDocument(
    collection: hyperbooksRef,
    data: {
      'moderator': moderator!.path,
      'title': title,
      'blurb': blurb,
      'startChapter': startChapter!.path,
      'nonMemberRole': nonMemberRole,
      'moderatorDisplayName': moderatorDisplayName,
    },
  );
  HyperbooksRecord h = HyperbooksRecord(
    reference: DocumentReference(path: doc.$id),
    moderator: moderator,
    title: title,
    blurb: blurb,
    startChapter: startChapter,
    nonMemberRole: nonMemberRole,
    modifiedTime: DateTime.now(),
    createdTime: DateTime.now(),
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

ConnectedUsersRecord fromDatabaseConnectedUserMap({
  Map<String, dynamic>? docMap
}) {
  ConnectedUsersRecord c = ConnectedUsersRecord(
    reference: DocumentReference(path: docMap!['\$id'] as String),
    user: DocumentReference(path: (docMap['user'] as String?)),
    status: (docMap['status'] as String?),
    displayName: (docMap['displayName'] as String?),
    requesting: (docMap['requesting'] as String?),
    parent: DocumentReference(path: (docMap['parent'] as String?)),
  );
  return c;
}

ChaptersRecord fromDatabaseChapterMap({
  Map<String, dynamic>? docMap,
}) {
  double doubleXCoord = 0.0;

  bool isInt = docMap!['xCoord'] is int;
  if(isInt){
    int x = docMap['xCoord'] as int;
    doubleXCoord = x.toDouble();
  } else {
    doubleXCoord = docMap['xCoord'] as double;
  }
  double doubleYCoord = 0.0;
  isInt = docMap['yCoord'] is int;
  if(isInt){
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
  if(isInt){
    int x = docMap['xCoord'] as int;
    doubleXCoord = x.toDouble();
  } else {
    doubleXCoord = docMap['xCoord'] as double;
  }
  double doubleYCoord = 0.0;
  isInt = docMap['yCoord'] is int;
  if(isInt){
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

Future<ChaptersRecord> createChapter({
  String? title,
  String? body,
  DocumentReference? author,
  double? xCoord,
  double? yCoord,
  DateTime? createdTime,
  DateTime? modifiedTime,
  DocumentReference? parent,
  String? authorDisplayName,
}) async {
  print('(N101)${authorDisplayName}');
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
  currentCachedChapterList.add(c);
  return c;
}

Future<ReadReferencesRecord> createReadReference({
  DocumentReference? chapter,
  DocumentReference? hyperbook,
  int? readStateIndex,
  double? xCoord,
  double? yCoord,
  DocumentReference? parent,
}) async {
  print('(N110)');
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
  return r;
}

Future<ConnectedUsersRecord> createConnectedUser({
  DocumentReference? user,
  String? status,
  String? displayName,
  String? requesting,
  DocumentReference? parent,
}) async {
  models.Document doc = await createDocument(
    collection: connectedUsersRef,
    data: {
      'user': user!.path,
      'status': status,
      'displayName': displayName,
      'requesting': requesting,
      'parent': parent!.path,
    },
  );
  ConnectedUsersRecord c = ConnectedUsersRecord(
    reference: DocumentReference(path: doc.$id),
    user: user,
    status: status,
    displayName: displayName,
    requesting: requesting,
    parent: parent,
  );

  addConnectedUserToCachedHyperbookList(
    hyperbook: parent,
    connectedUser: c,
  );
  print('(NY3)${parent.path}');
  return c;
}

Future<ConnectedUsersRecord> getOrCreateConnectedUser({
  DocumentReference? user,
  String? status,
  String? displayName,
  String? requesting,
  DocumentReference? parent,
}) async {
  List<ConnectedUsersRecord> cc = await listConnectedUsersList(parent: parent,
  user: user);
  print('(NY9)${cc.length}');
  if (cc.length < 1) {
    ConnectedUsersRecord c = await createConnectedUser(
      user: user,
      status: status,
      displayName: displayName,
      requesting: requesting,
      parent: parent,
    );
    return c;
  } else {
    return cc[0];
  }
}

Future<ReadReferencesRecord> getOrCreateReadReference({
  DocumentReference? user,
  DocumentReference? hyperbook,
  ChaptersRecord? chapter,
}) async {
  List<ReadReferencesRecord> rr = await listReadReferencsList(parent: user);
  print('(NQ2)${rr.length}');
  if (rr.length < 1) {
    print('(NQ3)${rr.length}');

    return await createReadReference(
      chapter: chapter!.reference,
      hyperbook: hyperbook,
      readStateIndex: kNotVisitedIndex,
      xCoord: chapter.xCoord,
      yCoord: chapter.yCoord,
      parent: user,
    );
  } else {
    print('(NQ20)${rr.length}');
      for(var r in rr){
        print('(NQ20)${r.chapter!.path}||||${ chapter!.reference!.path}');
        if(r.chapter!.path == chapter!.reference!.path){
          return r;
        }
      }
      print('(NQ3A)${rr.length}');

      return await createReadReference(

          chapter: chapter!.reference,
          hyperbook: hyperbook,
          readStateIndex: kNotVisitedIndex,
          xCoord: chapter.xCoord,
          yCoord: chapter.yCoord,
          parent: user,
        );

  }
}


Future<UsersRecord> createUser({
  DocumentReference? reference,
  String? email,
  String? displayName,
  DateTime? createdTime,
  String? phoneNumber,
  List<int>? chapterColorInts,
  DocumentReference? userReference,
  String id = '',
}) async {
  print('(M10`)${createdTime!.hour}');
  models.Document doc = await createDocument(
    collection: usersRef,
    data: {
      'email': email,
      'displayName': displayName,
      'createdTime': createdTime!.toIso8601String(),
      'phoneNumber': phoneNumber,
      'chapterColorInts': chapterColorInts,
      'userReference': userReference!.path,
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
  );
  return u;
}

Future<UsersRecord> getUser({DocumentReference? document}) async {
  models.Document doc =
      await getDocument(collection: usersRef, document: document);
  print(
      '(M1)${doc.data['chapterColorInts'].runtimeType}****${doc.data['chapterColorInts']}');
  List<int> colorInts = [];
  List<dynamic> dyn = doc.data['chapterColorInts'] as List<dynamic>;
  for (var x in dyn) {
    colorInts.add(x as int);
  }
  print('(M1A)${colorInts}');
  UsersRecord u = UsersRecord(
    reference: document,
    email: (doc.data['email']) as String,
    displayName: (doc.data['displayName']) as String,
    createdTime: DateTime.parse(doc.data['createdTime'] as String),
    phoneNumber: (doc.data['phoneNumber']) as String,
    chapterColorInts: colorInts,
    userReference:
        (DocumentReference(path: (doc.data['userReference']) as String)),
  );
  print('(N2005)${u}');
  return u;
}

Future<ChaptersRecord> getChapter({DocumentReference? document}) async {
  models.Document d =
      await getDocument(collection: chaptersRef, document: document);
  //print('(M1)${doc.data['chapterColorInts'].runtimeType}****${doc.data['chapterColorInts']}');
  double doubleXCoord = 0.0;

  bool isInt = d.data['xCoord'] is int;
  if(isInt){
    int x = d.data['xCoord'] as int;
    doubleXCoord = x.toDouble();
  } else {
    doubleXCoord = d.data['xCoord'] as double;
  }
  double doubleYCoord = 0.0;
  isInt = d.data['yCoord'] is int;
  if(isInt){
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
    createdTime: DateTime.parse(d.data['createdTime'] as String),
    modifiedTime: DateTime.parse(d.data['modifiedTime'] as String),
    parent: DocumentReference(path: (d.data['parent'] as String?)),
      authorDisplayName: (d.data['authorDisplayName'] as String?),

  );
  print('(N4005)${c}');
  return c;
}

Future<ReadReferencesRecord> getReadReference(
    {DocumentReference? document}) async {
  models.Document d =
      await getDocument(collection: readReferencesRef, document: document);
  //print('(M101)${doc.data['chapterColorInts'].runtimeType}****${doc.data['chapterColorInts']}');
  double doubleXCoord = 0.0;

  bool isInt = d.data['xCoord'] is int;
  if(isInt){
    int x = d.data['xCoord'] as int;
    doubleXCoord = x.toDouble();
  } else {
    doubleXCoord = d.data['xCoord'] as double;
  }
  double doubleYCoord = 0.0;
  isInt = d.data['yCoord'] is int;
  if(isInt){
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
  print('(N6005)${r}');
  return r;
}

Future<List<HyperbooksRecord>> listHyperbookList() async {
  print('(N12)${appwriteDatabases}');
  models.DocumentList docs = await listDocuments(collection: hyperbooksRef);
  List<HyperbooksRecord> hh = [];
  for (models.Document d in docs.documents) {
    print('(N1)${d.$id}&&&&${d.data}');
    HyperbooksRecord h = HyperbooksRecord(
        reference: DocumentReference(path: d.$id),
        moderator: DocumentReference(path: (d.data['moderator'] as String?)),
        title: (d.data['title'] as String?),
        blurb: (d.data['blurb'] as String?),
        startChapter:
            DocumentReference(path: (d.data['startChapter'] as String?)),
        nonMemberRole: (d.data['nonMemberRole'] as String?),
        createdTime: DateTime.parse(d.data['createdTime'] as String),
        modifiedTime: DateTime.parse(d.data['modifiedTime'] as String),
        moderatorDisplayName: (d.data['moderatorDisplayName'] as String?));
    hh.add(h);
  }
  print('(N1AA)${hh.length}');
  return hh;
}

Future<HyperbooksRecord> getHyperbook({DocumentReference? document}) async {
  models.Document d =
      await getDocument(collection: hyperbooksRef, document: document);
  //print('(M1)${doc.data['chapterColorInts'].runtimeType}****${doc.data['chapterColorInts']}');
  HyperbooksRecord h = HyperbooksRecord(
      reference: DocumentReference(path: d.$id),
      moderator: DocumentReference(path: (d.data['moderator'] as String?)),
      title: (d.data['title'] as String?),
      blurb: (d.data['blurb'] as String?),
      startChapter:
          DocumentReference(path: (d.data['startChapter'] as String?)),
      nonMemberRole: (d.data['nonMemberRole'] as String?),
      createdTime: DateTime.parse(d.data['createdTime'] as String),
      modifiedTime: DateTime.parse(d.data['modifiedTime'] as String),
      moderatorDisplayName: (d.data['moderatorDisplayName'] as String?));
  print('(N5005)${h}');
  return h;
}

Future<List<ConnectedUsersRecord>> listConnectedUsersList({
  required DocumentReference? parent,
  required DocumentReference? user,
}) async {
  print('(NY20)${parent!.path}¤¤¤¤${user}');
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
  print('(NY21)${docs.documents.length}¤¤¤¤${docs.documents}');

  List<ConnectedUsersRecord> cc = [];
  for (models.Document d in docs.documents) {
    ConnectedUsersRecord c = ConnectedUsersRecord(
      reference: DocumentReference(path: d.$id),
      user: DocumentReference(path: (d.data['user'] as String?)),
      status: (d.data['status'] as String?),
      displayName: (d.data['displayName'] as String?),
      requesting: (d.data['requesting'] as String?),
      parent: DocumentReference(path: (d.data['parent'] as String?)),
    );
    cc.add(c);
  }
  return cc;
}

Future<ConnectedUsersRecord> getRelevantConnectedUsersRecord({
  HyperbooksRecord? hyperbook,
  DocumentReference? user,
  String? displayName,
}) async {
  /*List<ConnectedUsersRecord> uu = await listConnectedUsersList(
    parent: hyperbook,
  );*/

  CachedHyperbook? currentCachedHyperbookRecord;
  for (CachedHyperbook ch in cachedHyperbookList) {
    if (ch.hyperbook!.reference!.path == hyperbook!.reference!.path) {
      currentCachedHyperbookRecord = ch;
      break;
    }
  }
  print('(NY6)${user!.path}****${currentCachedHyperbookRecord}');
  ConnectedUsersRecord? currentConnectedUser;
  if (currentCachedHyperbookRecord != null) {
    for (ConnectedUsersRecord c
        in currentCachedHyperbookRecord.connectedUserList) {
      print('(NY4)${c.reference!.path}^^^^${c.user!.path}++++${user!.path}');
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
    );
  }
  print('(NY5)${currentConnectedUser.reference!.path}');
  return currentConnectedUser;
}
/*

Future<void> updateConnectedUser() async {
  DocumentReference? connectedUs

}
*/

Future<List<ChaptersRecord>> listChaptersList({
  DocumentReference? parent,
}) async {
  print('(N106)${parent}¤¤¤¤${chaptersRef}');
  models.DocumentList docs = await listDocumentsWithOneQueryDocumentReference(
    collection: chaptersRef,
    attribute: 'parent',
    value: parent,
  );
  List<ChaptersRecord> cc = [];
  for (models.Document d in docs.documents) {
    print(
        '(NA1)${d.data['xCoord']}====${d.data['xCoord'].runtimeType}++++${d.data['yCoord']}****${d.data['xCoord'].runtimeType}');
    double doubleXCoord = 0.0;

    bool isInt = d.data['xCoord'] is int;
    if(isInt){
      int x = d.data['xCoord'] as int;
      doubleXCoord = x.toDouble();
    } else {
      doubleXCoord = d.data['xCoord'] as double;
    }
    double doubleYCoord = 0.0;
    isInt = d.data['yCoord'] is int;
    if(isInt){
      int y = d.data['yCoord'] as int;
      doubleYCoord = y.toDouble();
    } else {
      doubleYCoord = d.data['yCoord'] as double;
    }
    print('(NZ1)${d.data['yCoord'].runtimeType}&&&&${d.data['yCoord'] is int}££££${isInt}');
    ChaptersRecord c = ChaptersRecord(
      reference: DocumentReference(path: d.$id),
      title: (d.data['title'] as String?),
      body: (d.data['body'] as String?),
      author: DocumentReference(path: (d.data['author'] as String?)),
      xCoord: doubleXCoord,
      yCoord: doubleYCoord,
      createdTime: DateTime.parse(d.data['createdTime'] as String),
      modifiedTime: DateTime.parse(d.data['modifiedTime'] as String),
      parent: DocumentReference(path: (d.data['parent'] as String?)),
      authorDisplayName: (d.data['authorDisplayName'] as String?),

    );
    cc.add(c);
  }
  return cc;
}
Future<List<ReadReferencesRecord>> listReadReferencsList({
  DocumentReference? parent,
}) async {
  print('(N706)${parent!.path}');
  models.DocumentList? docs = await listDocumentsWithOneQueryDocumentReference(
    collection: readReferencesRef,
    attribute: 'parent',
    value: parent,
  );
  if(docs == null) {
    print('(NQ6A)');
    return [];
  }
  print('(NQ6B)${docs.documents.length}');
  List<ReadReferencesRecord> rr = [];
  for (models.Document d in docs.documents) {
 //  print(
  //      '(NA1)${d.data['xCoord']}====${d.data['xCoord'].runtimeType}++++${d.data.keys}****${d.data.values}^^^^${d.data.runtimeType}');
    double doubleXCoord = 0.0;
    bool isInt = d.data['xCoord'] is int;
    if(isInt){
      int x = d.data['xCoord'] as int;
      doubleXCoord = x.toDouble();
    } else {
      doubleXCoord = d.data['xCoord'] as double;
    }
    double doubleYCoord = 0.0;
    isInt = d.data['yCoord'] is int;
    if(isInt){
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
  return rr;
}

Future<List<UsersRecord>> listUsersListWithEmail({
  String? email,
}) async {
  print('(N2106)${email}¤¤¤¤${usersRef}');
  models.DocumentList docs = await listDocumentsWithOneQueryString(
    collection: usersRef,
    attribute: 'email',
    value: email,
  );
  List<UsersRecord> uu = [];
  for (models.Document d in docs.documents) {
    List<dynamic> cCIList = d.data['chapterColorInts'] as List<dynamic>;
    List<int> cCListInt =[];
    for(var cCIItem in cCIList){
      cCListInt.add(cCIItem as int);
    }
    print('(NY7)${cCListInt}');
    UsersRecord u = UsersRecord(
      reference: DocumentReference(path: d.$id),
      email: (d.data['email'] as String?),
      displayName: (d.data['displayName'] as String?),
      createdTime: DateTime.parse(d.data['createdTime'] as String),
      phoneNumber: (d.data['phoneNumber'] as String?),
      chapterColorInts: cCListInt,
      userReference:
          DocumentReference(path: (d.data['userReference'] as String?)),
    );
    uu.add(u);
  }
  return uu;
}

Future<void> loadCachedHyperbookLists(
  DocumentReference user, {
  bool fromCache = false,
}) async {
  if (hyperbookCacheValid) return;
  hyperbookList.clear();
  cachedHyperbookList.clear();
  print('(N13A)${client}');
  appwriteDatabases = Databases(client!);
  print('(N13B)${appwriteDatabases}');
  hyperbookList = await listHyperbookList();
  print('(N2)${hyperbookList.length}');
  for (HyperbooksRecord hyperbook in hyperbookList) {
    print('(N3)${hyperbook!.title}^^^^${hyperbookList.length}');
    List<ConnectedUsersRecord> connectedUsers = await listConnectedUsersList(
      parent: hyperbook.reference, user: null
    );
    print('(N4A)${connectedUsers}');
    //print('(N73)${0}');
    List<ChaptersRecord> chapters = await listChaptersList(
      parent: hyperbook.reference,
    );
    print('(N4B)${chapters}');
    //print('(N73)${0}');
    ConnectedUsersRecord? firstConnectedUser;
    if ((connectedUsers != null) && (connectedUsers.length > 0)) {
      firstConnectedUser = connectedUsers.first;
    }
    cachedHyperbookList.add(
      CachedHyperbook(
        hyperbook,
        firstConnectedUser,
        connectedUsers,
        chapters,
      ),
    );
    print('(N71)${hyperbookList.length}');
  }
  hyperbookCacheValid = true;
  // print('(N10)${cachedHyperbookList.first.hyperbook!.title}%%%%${cachedHyperbookList.first.connectedUserList.first.status}');
}

Future<void> loadCachedChaptersReadReferencesCachedHyperbookIndex(
{required DocumentReference? hyperbook,
 required UsersRecord? user,
}) async {
  currentCachedHyperbookIndex = getCurrentCachedHyperbookIndex(hyperbook: hyperbook!);
  currentCachedChapterList = await listChaptersList(parent: hyperbook!);
  print('(NQ1)${currentCachedChapterList.length}');
  currentCachedReadReferenceList.clear();
  for(ChaptersRecord c in currentCachedChapterList) {
    print('(NQ5)${c.title}');
    currentCachedReadReferenceList.add(await getOrCreateReadReference(
      user: currentUser!.reference,
      hyperbook: hyperbook,
      chapter: c,
    ));
  }
}

void invalidateHyperbookCache() async {
  hyperbookCacheValid = false;
  //await loadCachedHyperbookLists(currentUser!.reference! /*, fromCache: false*/);
}

UsersRecord? currentUser;
String currentUserDisplayName = '';
String currentUserEmail = '';

bool hyperbookCacheValid = false;
bool coonectedUsersCacheValid = false;

List<CachedHyperbook> cachedHyperbookList = [];

// CachedHyperbook? currentCachedHyperbook;
int? currentCachedHyperbookIndex;
int? currentCachedChapterIndex;
int? currentCachedReadReferenceIndex;
List<ChaptersRecord> currentCachedChapterList = [];
List<ReadReferencesRecord> currentCachedReadReferenceList = [];

//Function? setStateCallback;

//ChaptersRecord? currentCachedChapter;
//ReadReferencesRecord? currentCachedReadRecord;
List<ConnectedUsersRecord> currentCachedConnectedUsers = [];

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
  print('(N55A)${account}****${colorArray}');
  int x = colorArray![0].value;
  print('(N55B)${x}');
  final user = await account.get();
  Map<String, int> prefMap = {};
  if (user != null) {
    for (int i = 0; i < colorArray!.length; i++) {
      prefMap['color${i.toString()}'] = colorArray[i].value;
    }
    var response = await account.updatePrefs(prefs: prefMap);
    models.Preferences prefs = await account.getPrefs();
    print('(N56)${prefs.data['color0']}****${response.prefs}');
    ;
  }
}

Future<UsersRecord?> appwriteLogin(String email, String password) async {
  try {
    await account!.createEmailPasswordSession(
      email: email,
      password: password,
    );
  } on AppwriteException catch (e) {
    print('(N91P)${e.type}****${e.message}');
    if (e.message!.startsWith('Creation of a session is prohibited')) {}
  }
  final models.User user = await account!.get();

  //setState(() {
  loggedInUser = user;
  currentUser = await getUser(document: DocumentReference(path: user.$id));
  print(
      '(N57)${user.$id}****${currentUser!.reference!.path}!!!!${currentUser!.chapterColorInts}');
  currentUserDisplayName = currentUser!.displayName!;
  currentUserEmail = currentUser!.email!;
  return currentUser;
  // });
}

Future<void> getCurrentUserDetails() async {
  models.User user = await account!.get();
}

Future<void> appwriteLogout() async {
  account!.deleteSessions();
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
  print('(N5000)${user}&&&&${user.email}');
  UsersRecord userRecord = await createUser(
    reference: DocumentReference(path: id),
    email: email,
    displayName: 'Unknown',
    createdTime: DateTime.now(),
    phoneNumber: '',
    chapterColorInts: functions.returnDefaultChapterColorsInts(),
    userReference: DocumentReference(path: id),
    id: id,
  );

  print('(N5001)${userRecord}****${userRecord.email}');
  //setState(() {
  loggedInUser = user;
  currentUser = await getUser(document: DocumentReference(path: user.$id));
  currentUserDisplayName = currentUser!.displayName!;
  currentUserEmail = currentUser!.email!;
  // });
  print('(N5002)${userRecord}****${currentUser}');
  return userRecord;
}

class AuthUserStreamWidget extends StatelessWidget {
  const AuthUserStreamWidget({super.key, required this.builder});

  final WidgetBuilder builder;

  @override
  Widget build(BuildContext context) => StreamBuilder(
        stream: /*authenticatedUserStream*/ null,
        builder: (BuildContext context, _) => builder(context),
      );
}

bool canUserSeeHyperbook(DocumentReference? user, HyperbooksRecord? hyperbook) {
  print('(N404A)${hyperbook!.title}####${user}&&&&${hyperbook!.nonMemberRole}');
  // HyperbookType hyperbookType = getHyperbookType(hyperbook!.type);
  if (currentUser!.reference == null) return false;
  // if (hyperbookType.hyperbookVisibleToAllPlusLoggedOut) return true;
  if (hyperbook == null) return false;
  print(
      '(N404G)${hyperbook.moderator!.path}****${currentUser!.reference!.path}');
  if (hyperbook.moderator!.path == currentUser!.reference!.path) return true;
  String? role = hyperbook.nonMemberRole;
  print('(N404P)${role}');
  for (CachedHyperbook v in cachedHyperbookList) {
    if (v.hyperbook!.reference!.path == hyperbook.reference!.path) {
      for (ConnectedUsersRecord c in v.connectedUserList) {
        if (c.user!.path == user!.path) {
          role = c.status;
          break;
        }
      }
    }
  }
  print('(N404Q)${role}');
  if ((role == null) || (role == '') || (role == kRoleNone)) {
    print('(N404R)${role}');
    return false;
  } else {
    if ((role == kRoleObserver) ||
        (role == kRoleReader) ||
        (role == kRoleContributor) ||
        (role == kRoleReviewer) ||
        (role == kRoleEditor) ||
        (role == kRoleModerator)) {
      print('(N404S)${role}');
      return true;
    } else {
      print('(N404T)${role}');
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
  print('(N4800)${user}&&&${hyperbook!.title}');
  if (!canUserSeeHyperbook(user, hyperbook)) {
    return false;
  }
  String? role = hyperbook!.nonMemberRole;
  print('(N4801A)${role}');
  for (CachedHyperbook v in cachedHyperbookList) {
    print('(N4801B)${v.hyperbook!.title}~~~~${cachedHyperbookList.length}');
    if (v.hyperbook!.reference!.path == hyperbook!.reference!.path) {
      print('(N4801C)${v.connectedUserList.length}');
      for (ConnectedUsersRecord c in v.connectedUserList) {
        print(
            '(N4801D)${v.hyperbook!.reference}&&&${c}????${c.displayName}ÄÄÄÄ${c.user}');
        if (c.user!.path == user!.path) {
          print('(N4801E)${c.status}');
          role = c.status;
          break;
        }
      }
    }
  }
  print('(N4802)${role}');
  if ((role == null) || (role == '') || (role == kRoleNone)) {
    print('(N4803)${role}');
    return false;
  } else {
    if ((role == kRoleReader) ||
        (role == kRoleContributor) ||
        (role == kRoleReviewer) ||
        (role == kRoleEditor) ||
        (role == kRoleAuthor) ||
        (role == kRoleModerator)) {
      print('(N804)${role}');
      return true;
    } else {
      print('(N4805)${role}');
      return false;
    }
  }
}

bool canUserReadChapter(
    {DocumentReference? user,
    CachedHyperbook? cachedHyperbook,
    DocumentReference? chapter,
    DocumentReference? chapterAuthor,
    double? chapterXCoord,
    double? chapterYCoord}) {
  //%print('(N408A)${user}#####${visibleHyperbook!.hyperbook}???????${chapter}');
  //HyperbookType hyperbookType =
  //    getHyperbookType(cachedHyperbook!.hyperbook!.type);
//  if (user == null) return hyperbookType.hyperbookVisibleToAllPlusLoggedOut;
  if (cachedHyperbook!.hyperbook == null) return false;
  if (!canUserReadHyperbook(user, cachedHyperbook!.hyperbook)) return false;
  if (cachedHyperbook!.hyperbook!.moderator == user) return true;
  if (chapterAuthor == user) return true;
  return true;
}

bool canUserWriteChapter({
  DocumentReference? user,
  CachedHyperbook? cachedHyperbook,
  DocumentReference? chapter,
  DocumentReference? chapterAuthor,
  double? chapterXCoord,
  double? chapterYCoord,
}) {
  if (user == null) return false;
  if (!canUserReadHyperbook(user, cachedHyperbook!.hyperbook)) return false;
  if (cachedHyperbook.hyperbook!.moderator == user) return true;
  if (chapterAuthor!.path == user.path) return true;
  bool foundConnectedUser = false;
  String? role = cachedHyperbook.hyperbook!.nonMemberRole;
  for (CachedHyperbook v in cachedHyperbookList) {
    if (v.hyperbook!.reference!.path ==
        cachedHyperbook.hyperbook!.reference!.path) {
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

bool canUserDeleteChapter(
    {required DocumentReference? user,
    required CachedHyperbook? visibleHyperbook,
    required DocumentReference? chapter,
    required DocumentReference? chapterAuthor,
    required double? chapterXCoord,
    required double? chapterYCoord}) {
  //+//%print('(N408)${user}');
  if (user == null) return false;
  if (visibleHyperbook!.hyperbook!.moderator!.path == user.path) return true;
  if (chapterAuthor!.path == user.path) return true;
  return false;
}

(List<DocumentReference> chapterList, List<DocumentReference> connectedUserList)
    getCachedChapterListConnectedUserListFromHyperbook(
        {required DocumentReference hyperbook}) {
  for (CachedHyperbook c in cachedHyperbookList) {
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

void setCachedConnectedUsersList(DocumentReference hyperbook) {
  for (CachedHyperbook v in cachedHyperbookList) {
    if (v.hyperbook!.reference!.path == hyperbook.path) {
      currentCachedConnectedUsers = v.connectedUserList;
      print('(N3210)${currentCachedConnectedUsers.length}');
      break;
    }
  }
}

Future<void> setCachedHyperbookAndChapterList(
    DocumentReference hyperbook) async {
  for (int i = 0; i < cachedHyperbookList.length; i++) {
    var v = cachedHyperbookList[i];
    if (v.hyperbook!.reference!.path == hyperbook.path) {
      currentCachedHyperbookIndex = i;
      await setCachedChapterList(hyperbook);
      break;
    }
  }
}

Future<void> setCachedChapterList(DocumentReference hyperbook) async {
  currentCachedChapterList = await listChaptersList(parent: hyperbook);
}

bool canUserCommentChapter(
    {DocumentReference? user,
    CachedHyperbook? cachedHyperbook,
    DocumentReference? chapter,
    DocumentReference? chapterAuthor,
    double? chapterXCoord,
    double? chapterYCoord}) {
  print('(N408Z)${cachedHyperbook}');
  print('(N408A)${user}}######${cachedHyperbook!.hyperbook}???????${chapter}');
  bool foundConnectedUser = false;
  int? connectedUserIndex;
  for (int i = 0; i < cachedHyperbook!.connectedUserList.length; i++) {
    if (cachedHyperbook.connectedUserList[i].user!.path == user!.path) {
      connectedUserIndex = i;
      break;
    }
  }
  print('(N408B)${connectedUserIndex}');
  if (connectedUserIndex == null) return false;
  bool canRead = canUserReadChapter(
    user: user,
    cachedHyperbook: cachedHyperbook,
    chapter: chapter,
    chapterAuthor: chapterAuthor,
    chapterXCoord: chapterXCoord,
    chapterYCoord: chapterYCoord,
  );
  print('(N408C)${canRead}');
  if (!canRead) {
    return false;
  }
  print('(N408D)${canRead}');
  ConnectedUsersRecord c =
      cachedHyperbook.connectedUserList[connectedUserIndex];
  print('(N408E)${c.status}++++${c.reference!.path}');
  if ((c.status == kRoleReviewer) ||
      (c.status == kRoleContributor) ||
      (c.status == kRoleAuthor) ||
      (c.status == kRoleModerator)) {
    return true;
  }
  return false;
}

HyperbooksRecord? getHyperbookRecordFromCache({required DocumentReference? hyperbook}){
  for(CachedHyperbook h in cachedHyperbookList){
    if(h.hyperbook!.reference!.path == hyperbook!.path){
      return h.hyperbook;
    }
  }
  return null;
}

ChaptersRecord? getChapterFromCache(DocumentReference cRef){
  for(ChaptersRecord c in currentCachedChapterList){
    if(cRef.path == c.reference!.path){
      return c;
    }
  }
  return null;
}

int? getCurrentCachedHyperbookIndex({required DocumentReference hyperbook}){
  for(int i = 0; i < cachedHyperbookList.length; i++){
    if(cachedHyperbookList[i].hyperbook!.reference!.path == hyperbook.path){
      return i;
    }
  }
  return null;
}

void setCurrentCachedChapterIndex({required DocumentReference chapter}){
  for(int i = 0; i < currentCachedChapterList.length; i++){
    if(currentCachedChapterList[i].reference!.path == chapter.path){
      currentCachedChapterIndex = i;
      return;
    }
  }
  print('(NC17X)${chapter.path}++++${currentCachedChapterList.length}____${currentCachedChapterList.last.reference!.path}');
  currentCachedChapterIndex = null;
}

void setCurrentCachedReadReferenceIndex({required DocumentReference readReference}){
  for(int i = 0; i < currentCachedReadReferenceList.length; i++){
    if(currentCachedReadReferenceList[i].reference!.path == readReference.path){
      currentCachedReadReferenceIndex = i;
      return;
    }
  }
  print('(NC17X)${readReference.path}++++${currentCachedReadReferenceList.length}____${currentCachedReadReferenceList.last.reference!.path}');
  currentCachedReadReferenceIndex = null;
}

ReadReferencesRecord? getReadReferenceFromChapter({
  required DocumentReference? chapter,
  required DocumentReference? user,
}){
  for(int i = 0; i < currentCachedReadReferenceList.length; i++){
    if((currentCachedReadReferenceList[i].chapter!.path == chapter!.path) && (currentCachedReadReferenceList[i].parent!.path == user!.path)){
      return currentCachedReadReferenceList[i];
  }
  }
  return null;
}

void addConnectedUserToCachedHyperbookList({
  DocumentReference? hyperbook,
  ConnectedUsersRecord? connectedUser,
}){
  int? i = getCurrentCachedHyperbookIndex(hyperbook: hyperbook!);
  print('(NY1)${i}');
  if(i != null) {
    cachedHyperbookList[i].connectedUserList.add(connectedUser!);
    print('(NY2)${connectedUser.reference!.path}****${cachedHyperbookList[i].connectedUserList.length}');
  }
}



/*Future<void>? updateReadReferences(
    DocumentReference hyperbookReference,
    List<ChaptersRecord> chapters,
   //bool isRequestingReader, // if false the isRequestingWriter
    ) async {
  //+//%print('(N260)${currentUserReference}?????${hyperbookReference}¤${chapters}');
  for (var chapter in chapters) {
    //+//%print('(N261)${hyperbookReference}¤${chapter.reference}');
    List<ReadReferencesRecord> readReferences =
    await queryReadReferencesRecordOnce(
      parent: currentUserReference,
      queryBuilder: (Query<Object?> ReadReferencesRecord) =>
          ReadReferencesRecord.where('chapter', isEqualTo: chapter.reference),
    );
    final Map<String, dynamic> readReferenceCreateData =
    createReadReferencesRecordData(
      chapter: chapter.reference,
      hyperbook: hyperbookReference,
      readStateIndex: 1,
      xCoord: chapter.xCoord,
      yCoord: chapter.yCoord,
    );
    //+//%print('(N262)${readReferences}¤${readReferenceCreateData}');
    if (readReferences.length == 0) {
      await ReadReferencesRecord.createDoc(currentUserReference!)
          .set(readReferenceCreateData);
      //%print('(N213)${readReferenceCreateData}');
    } else {
      DocumentReference firstReadReference = readReferences[0].reference;
      //  await firstReadReference.update(readReferenceCreateData);
      ////%print('(N214)${readReferenceCreateData}');
    }
  }
}*/
