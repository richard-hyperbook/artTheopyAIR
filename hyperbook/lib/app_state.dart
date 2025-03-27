import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
// import '/auth/firebase_auth/auth_util.dart';
// import '/backend/push_notifications/push_notifications_util.dart';

// import '/backend/backend.dart';
import 'flutter_flow/flutter_flow_util.dart';
import 'package:hyperbook/custom_code/widgets/permissions.dart';
import '../../flutter_flow/random_data_util.dart' as random_data;
import 'package:hyperbook/custom_code/widgets/toast.dart';
import 'flutter_flow/flutter_flow_theme.dart';
import 'dart:math';
import 'appwrite_interface.dart';

final int versionNumber = 76;

class FFAppState extends ChangeNotifier {
  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();
  static final FFAppState _instance = FFAppState._internal();

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _introductionHyperbook =
          DocumentReference(path: prefs.getString('ff_introductionHyperbook')/*?.ref ??
              _introductionHyperbook*/);
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  DocumentReference? _currentHyperbook;
  DocumentReference? get currentHyperbook => _currentHyperbook;
  set currentHyperbook(DocumentReference? value) {
    _currentHyperbook = value;
  }

  String _currentHyperbookTitle = 'DummyTitle';
  String get currentHyperbookTitle => _currentHyperbookTitle;
  set currentHyperbookTitle(String value) {
    _currentHyperbookTitle = value;
  }

  List<Color> _chosenColors = <Color>[];
  List<Color> get chosenColors => _chosenColors;
  set chosenColors(List<Color> value) {
    _chosenColors = value;
  }

  void addToChosenColors(Color value) {
    _chosenColors.add(value);
  }

  void removeFromChosenColors(Color value) {
    _chosenColors.remove(value);
  }

  void removeAtIndexFromChosenColors(int index) {
    _chosenColors.removeAt(index);
  }

  void updateChosenColorsAtIndex(
      int index,
      Color Function(Color) updateFn,
      ) {
    _chosenColors[index] = updateFn(_chosenColors[index]);
  }

  int _currentChapterStateIndex = 0;
  int get currentChapterStateIndex => _currentChapterStateIndex;
  set currentChapterStateIndex(int value) {
    _currentChapterStateIndex = value;
  }

  String _currentChapterTitle = 'Unknown';
  String get currentChapterTitle => _currentChapterTitle;
  set currentChapterTitle(String value) {
    _currentChapterTitle = value;
    notifyListeners();
  }

  String _currentBody = '';
  String get currentBody => _currentBody;
  set currentBody(String value) {
    _currentBody = value;
  }

  List<int> _chaptersReadState = <int>[];
  List<int> get chaptersReadState => _chaptersReadState;
  set chaptersReadState(List<int> value) {
    _chaptersReadState = value;
  }

  void addToChaptersReadState(int value) {
    _chaptersReadState.add(value);
  }

  void removeFromChaptersReadState(int value) {
    _chaptersReadState.remove(value);
  }

  void removeAtIndexFromChaptersReadState(int index) {
    _chaptersReadState.removeAt(index);
  }

  void updateChaptersReadStateAtIndex(
      int index,
      int Function(int) updateFn,
      ) {
    _chaptersReadState[index] = updateFn(_chaptersReadState[index]);
  }

  List<DocumentReference> _chaptersRead = <DocumentReference>[];
  List<DocumentReference> get chaptersRead => _chaptersRead;
  set chaptersRead(List<DocumentReference> value) {
    _chaptersRead = value;
  }

  void addToChaptersRead(DocumentReference value) {
    _chaptersRead.add(value);
  }

  void removeFromChaptersRead(DocumentReference value) {
    _chaptersRead.remove(value);
  }

  void removeAtIndexFromChaptersRead(int index) {
    _chaptersRead.removeAt(index);
  }

  void updateChaptersReadAtIndex(
      int index,
      DocumentReference Function(DocumentReference) updateFn,
      ) {
    _chaptersRead[index] = updateFn(_chaptersRead[index]);
  }

  List<Color> _chaptersReadStateColors = <Color>[];
  List<Color> get chaptersReadStateColors => _chaptersReadStateColors;
  set chaptersReadStateColors(List<Color> value) {
    _chaptersReadStateColors = value;
  }

  void addToChaptersReadStateColors(Color value) {
    _chaptersReadStateColors.add(value);
  }

  void removeFromChaptersReadStateColors(Color value) {
    _chaptersReadStateColors.remove(value);
  }

  void removeAtIndexFromChaptersReadStateColors(int index) {
    _chaptersReadStateColors.removeAt(index);
  }

  void updateChaptersReadStateColorsAtIndex(
      int index,
      Color Function(Color) updateFn,
      ) {
    _chaptersReadStateColors[index] = updateFn(_chaptersReadStateColors[index]);
  }

  List<DocumentReference> _chaptersReadReferences =
  <DocumentReference>[];
  List<DocumentReference> get chaptersReadReferences => _chaptersReadReferences;
  set chaptersReadReferences(List<DocumentReference> value) {
    _chaptersReadReferences = value;
  }

  void addToChaptersReadReferences(DocumentReference value) {
    _chaptersReadReferences.add(value);
  }

  void removeFromChaptersReadReferences(DocumentReference value) {
    _chaptersReadReferences.remove(value);
  }

  void removeAtIndexFromChaptersReadReferences(int index) {
    _chaptersReadReferences.removeAt(index);
  }

  void updateChaptersReadReferencesAtIndex(
      int index,
      DocumentReference Function(DocumentReference) updateFn,
      ) {
    _chaptersReadReferences[index] = updateFn(_chaptersReadReferences[index]);
  }

  DocumentReference? _chosenModerator;
  DocumentReference? get chosenModerator => _chosenModerator;
  set chosenModerator(DocumentReference? value) {
    _chosenModerator = value;
  }
/*

  HyperbookType? _chosenHyperbookType;
  HyperbookType? get chosenHyperbookType => _chosenHyperbookType;
  set chosenHyperbookType(HyperbookType? value) {
    _chosenHyperbookType = value;
  }
*/

  DocumentReference? _currentChapter;
  DocumentReference? get currentChapter => _currentChapter;
  set currentChapter(DocumentReference? value) {
    _currentChapter = value;
  }

  bool _filterByModerator = false;
  bool get filterByModerator => _filterByModerator;
  set filterByModerator(bool value) {
    _filterByModerator = value;
  }

  DocumentReference? _introductionHyperbook;
  DocumentReference? get introductionHyperbook => _introductionHyperbook;
  set introductionHyperbook(DocumentReference? value) {
    _introductionHyperbook = value;
    value != null
        ? prefs.setString('ff_introductionHyperbook', value.path!)
        : prefs.remove('ff_introductionHyperbook');
  }

  bool _canReadCurrentHyperbook = false;
  bool get canReadCurrentHyperbook => _canReadCurrentHyperbook;
  set canReadCurrentHyperbook(bool value) {
    _canReadCurrentHyperbook = value;
  }

  bool _canEditCurrentHyperbook = false;
  bool get canEditCurrentHyperbook => _canEditCurrentHyperbook;
  set canEditCurrentHyperbook(bool value) {
    _canEditCurrentHyperbook = value;
  }

  List<bool> _canRead = <bool>[];
  List<bool> get canRead => _canRead;
  set canRead(List<bool> value) {
    _canRead = value;
  }

  void addToCanRead(bool value) {
    _canRead.add(value);
  }

  void removeFromCanRead(bool value) {
    _canRead.remove(value);
  }

  void removeAtIndexFromCanRead(int index) {
    _canRead.removeAt(index);
  }

  void updateCanReadAtIndex(
      int index,
      bool Function(bool) updateFn,
      ) {
    _canRead[index] = updateFn(_canRead[index]);
  }

  List<bool> _canEdit = <bool>[];
  List<bool> get canEdit => _canEdit;
  set canEdit(List<bool> value) {
    _canEdit = value;
  }

  void addToCanEdit(bool value) {
    _canEdit.add(value);
  }

  void removeFromCanEdit(bool value) {
    _canEdit.remove(value);
  }

  void removeAtIndexFromCanEdit(int index) {
    _canEdit.removeAt(index);
  }

  void updateCanEditAtIndex(
      int index,
      bool Function(bool) updateFn,
      ) {
    _canEdit[index] = updateFn(_canEdit[index]);
  }

  bool _canReadThisHyperbook = false;
  bool get canReadThisHyperbook => _canReadThisHyperbook;
  set canReadThisHyperbook(bool value) {
    _canReadThisHyperbook = value;
  }

  bool _canCollaborateThisHyperbook = false;
  bool get canCollaborateThisHyperbook => _canCollaborateThisHyperbook;
  set canCollaborateThisHyperbook(bool value) {
    _canCollaborateThisHyperbook = value;
  }
}

LatLng? _latLngFromString(String? val) {
  if (val == null) {
    return null;
  }
  final List<String> split = val.split(',');
  final double lat = double.parse(split.first);
  final double lng = double.parse(split.last);
  return LatLng(lat, lng);
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}

Color? _colorFromIntValue(int? val) {
  if (val == null) {
    return null;
  }
  return Color(val);
}

/*


CONNECTEDUSER STATUS: Moderator, Reader, Writer (modify only own chapters, add chapters as comments),
Editor (modify all chapters)

HYPERBOOK VISIBILITY: Open, Only to Readers, Writers and Editors, Only to Moderator, Only Title and Blurb

1. Discussion Group: Moderator invites writers. Hyperbook hidden.
2. Collaborative Document: Moderator invites writers and editors. Hyperbook hidden.
3. Invited Forum: Writers can request to be admitted; Open to all readers. Hyperbook on public list.
4. Open for comments: Open to all as writers. Hyperbook on public list
5. Frozen Document: Readers can request to gain access. Hyperbook on public list.
6. Closed Document: Moderator invites readers. Hyperbook hidden.

*/

const _chars = 'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';
Random _rnd = Random();
String getRandomString(int length) => String.fromCharCodes(Iterable.generate(
    length, (_) => _chars.codeUnitAt(_rnd.nextInt(_chars.length))));

bool isUserTheModerator(DocumentReference user, HyperbooksRecord hyperbook) {
  //+//%print('(N403)${user}');
  return (hyperbook.moderator == user);
}

bool canUserReadHyperbook(
    DocumentReference? user, HyperbooksRecord? hyperbook) {
  print('(N4800)${user}&&&${hyperbook!.title}');
  if(!canUserSeeHyperbook(user, hyperbook)){
    return false;
  }
  bool foundConnectedUser = false;
  String? role = hyperbook!.nonMemberRole;
  print('(N4801A)${role}');
  for (CachedHyperbook v in cachedHyperbookList) {
    print('(N4801B)${v.hyperbook!.title}~~~~${cachedHyperbookList.length}');
    if (v.hyperbook!.reference == hyperbook!.reference) {
      print('(N4801C)${v.connectedUserList.length}');
      for(ConnectedUsersRecord c in v.connectedUserList) {
        print('(N4801D)${v.hyperbook!.reference}&&&${c}????${c.display_name}ÄÄÄÄ${c.user}');
        if (c.user == user) {
          print('(N4801E)${c.status}');
          foundConnectedUser = true;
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
    if (
    (role == kRoleReader) ||
        (role == kRoleContributor) ||
        (role == kRoleReviewer) ||
        (role == kRoleEditor)) {
      print('(N804)${role}');
      return true;
    } else {
      print('(N4805)${role}');
      return false;
    }
  }
}

bool canUserSeeHyperbook(
    DocumentReference? user, HyperbooksRecord? hyperbook) {
  print('(N404A)${hyperbook!.title}####${user}&&&&${hyperbook!.nonMemberRole}');
  // HyperbookType hyperbookType = getHyperbookType(hyperbook!.type);
  if (user == null) return false;
  // if (hyperbookType.hyperbookVisibleToAllPlusLoggedOut) return true;
  if (hyperbook == null) return false;
  if (hyperbook.moderator == user) return true;
  bool foundConnectedUser = false;
  String? role = hyperbook.nonMemberRole;
  print('(N404P)${role}');

  for (CachedHyperbook v in cachedHyperbookList) {
    if (v.hyperbook!.reference == hyperbook.reference) {
      if(v.connectedUser!.user == user){
        foundConnectedUser = true;
        role = v.connectedUser!.status;
        break;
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
        (role == kRoleEditor)) {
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
  print('(N406A)${user}');
  if (user == null) return false;
  // if (readreferences == null) return true;
  if (hyperbook == null) return false;
  // HyperbookType hyperbookType = getHyperbookType(hyperbook.type);
  if (hyperbook.moderator == user) return false;
  /*
  bool found = false;
  for (var readReference in cachedReadReferenceList) {
    if (hyperbook.reference == readReference.hyperbook) {
      if ((hyperbookType.readersCanRequest) || (hyperbookType.writersCanRequest)){
        found = true;
        break;
      }
    }
  }
  */
  bool foundConnectedUser = false;
  String? role = hyperbook.nonMemberRole;
  print('(N406B)${role}');
  for (CachedHyperbook v in cachedHyperbookList) {
    if (v.hyperbook!.reference == hyperbook.reference) {
      if(v.connectedUser!.user == user) {
        foundConnectedUser = true;
        role = v.connectedUser!.status;
        break;
      }
    }
  }
  print('(N406C)${role}');
  if ((role == null) || (role == '')) {
    return false;
  } else {
    if ((role == kRoleObserver) ||
        (role == kRoleReader) ||
        (role == kRoleContributor) ||
        (role == kRoleReviewer) ||
        (role == kRoleEditor)) {
      return true;
    } else {
      return false;
    }
  }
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
  if (chapterAuthor == user) return true;
  bool foundConnectedUser = false;
  String? role = cachedHyperbook!.hyperbook!.nonMemberRole;
  for (CachedHyperbook v in cachedHyperbookList) {
    if (v.hyperbook!.reference == cachedHyperbook.hyperbook!.reference) {
      foundConnectedUser = true;
      role = v.connectedUser!.status;
      break;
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
  if (visibleHyperbook!.hyperbook!.moderator == user) return true;
  if (chapterAuthor == user) return true;
  return false;
}

/*
bool canUserInsertLinkChapter(
    DocumentReference? user,
    List<ReadReferencesRecord>? readreferences,
    HyperbooksRecord? hyperbook,
    ChaptersRecord? chapter) {
  //+//%print('(N408)${user}');
  if (user == null) return false;
  //HyperbookType hyperbookType = getHyperbookType(hyperbook!.type);
  //if (readreferences == null) return true;
  if (hyperbook == null) return true;
  if (!canUserReadHyperbook(user, hyperbook)) return false;
  if (hyperbook.moderator == user) return true;

  bool found = false;
  for (var readReference in readreferences) {
    if ((hyperbook.reference == readReference.hyperbook) &&
        (chapter!.reference == readReference.chapter)) {
      if (hyperbookType.hyperbookVisibleToReaders) {
        if (user == readReference.canInsertLink) {
          found = true;
          break;
        }
      }
    }
  }

  //+//%print('(N409C)${found}');
  return found;
}
*/

/*

Future<void>? updateReadReferences(
    DocumentReference hyperbookReference,
    List<ChaptersRecord> chapters,
    bool isRequestingReader, // if false the isRequestingWriter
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
}

/*
Future<void>? updateReadReferencesFromRole({
  required DocumentReference user,
  required DocumentReference hyperbookReference,
  required String role, // if false the isRequestingWriter
}) async {
  //%print('(N3701)${currentUserReference}?????${hyperbookReference}¤${role}');
  List<ReadReferencesRecord> readReferences =
      await queryReadReferencesRecordOnce(
    parent: user,
    queryBuilder: (Query<Object?> ReadReferencesRecord) =>
        ReadReferencesRecord.where('hyperbook', isEqualTo: hyperbookReference),
  );
  //%print('(N3702)${user}====${hyperbookReference}¤¤¤¤${readReferences.length}');
  bool canRead = false;
  bool canWrite = false;
  bool canComment = false;
  bool canInsertLink = false;
  switch (role) {
    case kRoleEditor:
      canRead = true;
      canWrite = true;
      canComment = true;
      canInsertLink = true;
      break;
    case kRoleContributor:
      canRead = true;
      canWrite = false;
      canComment = true;
      canInsertLink = true;
      break;
    case kRoleReviewer:
      canRead = true;
      canWrite = false;
      canComment = true;
      canInsertLink = false;
      break;
    case kRoleReader:
      canRead = true;
      canWrite = false;
      canComment = false;
      canInsertLink = false;
      break;
    default:
      canRead = false;
      canWrite = false;
      canComment = false;
      canInsertLink = false;
  }
  final Map<String, dynamic> readReferenceCreateData =
      createReadReferencesRecordData(
    canRead: canRead,
    canWrite: canWrite,
    canComment: canComment,
    canInsertLink: canInsertLink,
  );
  for (ReadReferencesRecord r in readReferences) {
    r.reference.update(readReferenceCreateData);
    //%print('(N3703)${r}.${readReferenceCreateData}');
  }
}

 */

Future<void>? createMissingReadReferences(
    HyperbooksRecord hyperbook,
    bool canWrite,
    bool canComment,
    ) async {
  //%print('(N900)${currentUserReference}?????${hyperbook}');
  bool found = false;
  for (ReadReferencesRecord readReference in readReferenceList) {
    if (readReference.hyperbook == hyperbook.reference) {
      found = true;
      break;
    }
  }
  if (found) return;
  List<ChaptersRecord> chapterList =
  await queryChaptersRecordOnce(parent: hyperbook.reference);
  for (var chapter in chapterList) {
    //%print('(N901)${hyperbook}¤${chapter.reference}');
    final Map<String, dynamic> readReferenceCreateData =
    createReadReferencesRecordData(
      chapter: chapter.reference,
      hyperbook: hyperbook.reference,
      readStateIndex: 1,
      xCoord: chapter.xCoord,
      yCoord: chapter.yCoord,
    );
    //%print('(N902)${readReferenceCreateData}');
    await ReadReferencesRecord.createDoc(currentUserReference!)
        .set(readReferenceCreateData);
    //%print('(N903)');
  }
}

Future<void> updateConnectedUsers(
    DocumentReference hyperbookReference,
    bool isRequestingReader, // if false the isRequestingWriter
    ) async {
  String status = 'Requesting Writer';
  if (isRequestingReader) status = 'Requesting Reader';
  final Map<String, dynamic> connectedUsersCreateData =
  createConnectedUsersRecordData(
    user: currentUserReference,
    status: status,
    displayName: currentUserDisplayName,
  );
  List<ConnectedUsersRecord> connectedUsers =
  await queryConnectedUsersRecordOnce(
    parent: hyperbookReference,
    queryBuilder: (Query<Object?> ConnectedUsersRecord) =>
        ConnectedUsersRecord.where('user', isEqualTo: currentUserReference),
  );

  if (connectedUsers.length == 0) {
    await ConnectedUsersRecord.createDoc(hyperbookReference)
        .set(connectedUsersCreateData);
    //+//%print('(N273)${connectedUsersCreateData}');
  } else {
    if (connectedUsers[0].status == 'Reader') {
      connectedUsersCreateData['status'] = 'Reader - Requesting Writer';
    }
    DocumentReference firstConnectedUser = connectedUsers[0].reference;
    await firstConnectedUser.update(connectedUsersCreateData);
  }
}

Future<void> updateConnectedUsersWithRequestedRole(
    BuildContext context,
    DocumentReference hyperbookReference,
    String requestedRole,
    String hyperbookTitle,
    DocumentReference hyperbookModerator,
    String moderatorDisplayName,
    ) async {
  final Map<String, dynamic> connectedUsersCreateData =
  createConnectedUsersRecordData(
    user: currentUserReference,
    requesting: requestedRole,
    displayName: currentUserDisplayName,
  );
  List<ConnectedUsersRecord> connectedUsers =
  await queryConnectedUsersRecordOnce(
    parent: hyperbookReference,
    queryBuilder: (Query<Object?> ConnectedUsersRecord) =>
        ConnectedUsersRecord.where('user', isEqualTo: currentUserReference),
  );
  if (connectedUsers.length == 0) {
    await ConnectedUsersRecord.createDoc(hyperbookReference)
        .set(connectedUsersCreateData);
    //+//%print('(N273)${connectedUsersCreateData}');
  } else {
    DocumentReference firstConnectedUser = connectedUsers[0].reference;
    await firstConnectedUser.update(connectedUsersCreateData);
  }
  String indefArticle = 'a';
  if (requestedRole == kRoleEditor) {
    indefArticle = 'an';
  }
  triggerPushNotification(
    notificationTitle: 'Request for Hyperbook: ${hyperbookTitle}',
    notificationText:
    'user: ${currentUserDisplayName} requests to be ${indefArticle} ${requestedRole}',
    notificationSound: 'default',
    userRefs: [hyperbookModerator],
    initialPageName: 'hyperbook_display',
    parameterData: {},
  );
  toast(context, 'Request sent to ${moderatorDisplayName}', ToastKind.success);
}

//***********************************************************

Future<ChaptersRecord>? createChapter(
    String? title,
    String? body,
    ) async {
  //%print('(N885)${title}');
  final Map<String, dynamic> chaptersCreateData = createChaptersRecordData(
    title: title,
    body: body,
    xCoord: random_data.randomDouble(20, 400),
    yCoord: random_data.randomDouble(20, 500),
    author: currentUserReference,
  );
  //%print('(N91)${chaptersCreateData}');
  DocumentReference doc =
  ChaptersRecord.createDoc(FFAppState().currentHyperbook!);
  await doc.set(chaptersCreateData);
  ChaptersRecord chapterJustCreated =
  ChaptersRecord.getDocumentFromData(chaptersCreateData, doc);
  //%print('(N892)${doc}');
  //%print('(N893)$chapterJustCreated');
  return chapterJustCreated;
}

Future<void> createReadReference(
    DocumentReference hyperbook,
    DocumentReference chapter,
    DocumentReference? chapterAuthor,
    double? chapterXCoord,
    double? chapterYCoord) async {
  final Map<String, dynamic> readReferenceCreateData =
  createReadReferencesRecordData(
    chapter: chapter,
    readStateIndex: 1,
    hyperbook: hyperbook,
    xCoord: chapterXCoord,
    yCoord: chapterYCoord,
  );
  await ReadReferencesRecord.createDoc(currentUserReference!)
      .set(readReferenceCreateData);
}

Future<DocumentReference> createConnectedUsersRecord({
  String? role = kRoleAuthor,
  DocumentReference? hyperbook,
  DocumentReference? user,
  String? displayName,
  String? requesting,
}) async {
  if (user == null) {
    user = currentUserReference;
  }
  final Map<String, dynamic> connectedUsersCreateData =
  createConnectedUsersRecordData(
    user: user,
    requesting: requesting,
    status: role,
    displayName: displayName,
  );
  //%print('(N273A)${displayName}&&&&${connectedUsersCreateData}');
  List<ConnectedUsersRecord> connectedUsers =
  await queryConnectedUsersRecordOnce(
    parent: hyperbook,
    queryBuilder: (Query<Object?> ConnectedUsersRecord) =>
        ConnectedUsersRecord.where('user', isEqualTo: user),
  );
  print('(N273B)${connectedUsersCreateData}#${connectedUsers}');
  if (connectedUsers.length == 0) {
    await ConnectedUsersRecord.createDoc(hyperbook!)
        .set(connectedUsersCreateData);
    //%print('(N273C)${connectedUsersCreateData}#${connectedUsers}');
    connectedUsers = await queryConnectedUsersRecordOnce(
      parent: hyperbook,
      queryBuilder: (Query<Object?> ConnectedUsersRecord) =>
          ConnectedUsersRecord.where('user', isEqualTo: user),
    );
    //%print('(N273D)${connectedUsersCreateData}#${connectedUsers}');
  }
  DocumentReference firstConnectedUser = connectedUsers[0].reference;
  //%print('(N273E)${connectedUsersCreateData}#${connectedUsers}');
  await firstConnectedUser.update(connectedUsersCreateData);
  //%print('(N273F)${connectedUsersCreateData}#${connectedUsers}');
  return firstConnectedUser;
}

Future<DocumentReference> getOrCreateConnectedUsersRecord(
    {String? role = kRoleAuthor,
      DocumentReference? hyperbook,
      DocumentReference? user,
      String? displayName}) async {
  print('(N2040)${user}');
  if (user == null) {
    user = currentUserReference;
  }
  List<ConnectedUsersRecord> connectedUsers = [];
  //%print('(N2041)${connectedUsers}');
  connectedUsers = await queryConnectedUsersRecordOnce(
    parent: hyperbook,
    queryBuilder: (Query<Object?> ConnectedUsersRecord) =>
        ConnectedUsersRecord.where('user', isEqualTo: user),
  );
  //%print('(N2042)${connectedUsers}');
  if (connectedUsers.length == 0) {
    await createConnectedUsersRecord(
        role: role,
        hyperbook: hyperbook,
        user: user,
        displayName: displayName,
        requesting: '');
    //%print('(N2043)${connectedUsers}');
    connectedUsers = await queryConnectedUsersRecordOnce(
        parent: hyperbook,
        queryBuilder: (Query<Object?> ConnectedUsersRecord) =>
            ConnectedUsersRecord.where('user', isEqualTo: user));
    //%print('(N2044)${connectedUsers}');
  }
  //%print('(N2045)${connectedUsers}');
  return connectedUsers[0].reference;
}

Future<void> createReadReferences(DocumentReference hyperbook) async {
  List<ChaptersRecord> chapters =
  await queryChaptersRecordOnce(parent: hyperbook);
  for (ChaptersRecord chapter in chapters) {
    final Map<String, dynamic> readReferenceCreateData =
    createReadReferencesRecordData(
      chapter: chapter.reference,
      readStateIndex: 1,
      hyperbook: hyperbook,
      xCoord: chapter.xCoord,
      yCoord: chapter.yCoord,
    );
    await ReadReferencesRecord.createDoc(currentUserReference!);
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
  /*
  bool found = false;
  bool canRead = false;
  for (var readReference in cachedReadReferenceList) {
    if ((cachedHyperbook!.hyperbook!.reference == readReference.hyperbook) &&
        (chapter == readReference.chapter)) {
      if (hyperbookType.hyperbookVisibleToReaders) {
        found = true;
        if (readReference.canRead) {
          canRead = true;
        }
        break;
      }
    }
  }
  if (!found) {
    createReadReference(
      cachedHyperbook!.hyperbook!.reference,
      chapter!,
      chapterAuthor,
      chapterXCoord,
      chapterYCoord,
    ); // deliberately not waiting for readReference to be created


  }

   */
  //+//%print('(N409A)${found}');
  String role = cachedHyperbook.connectedUser!.status;
  if ((role == null) || (role == kRoleNone) || (role == kRoleObserver))
    return false;
  return true;
}

bool canUserCommentChapter(
    {DocumentReference? user,
      CachedHyperbook? visibleHyperbook,
      DocumentReference? chapter,
      DocumentReference? chapterAuthor,
      double? chapterXCoord,
      double? chapterYCoord}) {
  //%print('(N408A)${user}}######${visibleHyperbook!.hyperbook}???????${chapter}');
  if (visibleHyperbook!.connectedUser == null) return false;
  bool canRead = canUserReadChapter(
    user: user,
    cachedHyperbook: visibleHyperbook,
    chapter: chapter,
    chapterAuthor: chapterAuthor,
    chapterXCoord: chapterXCoord,
    chapterYCoord: chapterYCoord,
  );
  if (!canRead) {
    return false;
  }
  if ((visibleHyperbook.connectedUser!.status == kRoleReviewer) ||
      (visibleHyperbook.connectedUser!.status == kRoleContributor) ||
      (visibleHyperbook.connectedUser!.status == kRoleAuthor)) {
    return true;
  }
  return false;
}

const double kPhonewWidthThreashold = 650;
const double kIntroductionChapterXCoord = 50;
const double kIntroductionChapterYCoord = 50;

class CachedHyperbook {
  HyperbooksRecord? hyperbook;
  ConnectedUsersRecord? connectedUser;
  List<ConnectedUsersRecord> connectedUserList = [];
  CachedHyperbook(
      HyperbooksRecord? hyperbook1,
      ConnectedUsersRecord? connectedUser1,
      List<ConnectedUsersRecord> connectedUserList1,
      ) {
    this.hyperbook = hyperbook1;
    this.connectedUser = connectedUser1;
    this.connectedUserList.clear;
    for (ConnectedUsersRecord c in connectedUserList1) {
      this.connectedUserList.add(c);
    }
    //%print(
    //  '(N2080)${this.hyperbook!.title}¤¤¤¤${this.connectedUserList.length}');
  }
}

Future<void> loadCachedHyperbookLists(DocumentReference user,
    {bool fromCache = false}) async {
  if (hyperbookCacheValid) return;
  hyperbookList.clear();
  cachedHyperbookList.clear();
  //%print('(N2060)$user%${FFAppState().introductionHyperbook}');
  hyperbookList = await queryHyperbooksRecordOnce();
  print('(N2061-1)${hyperbookList.length}');
  for (HyperbooksRecord hyperbook in hyperbookList) {
    List<ConnectedUsersRecord> connectedUsers =
    await queryConnectedUsersRecordOnce(
      parent: hyperbook.reference,
      fromCache: fromCache,
      // queryBuilder: (Query<Object?> ConnectedUsersRecord) =>
      //     ConnectedUsersRecord.where('user', isEqualTo: user),
    );
    print('(N2061-2)${hyperbookList.length}');
    //%print('(N2062)${0}');
    if (connectedUsers.length > 0) {
      cachedHyperbookList.add(
          CachedHyperbook(hyperbook, connectedUsers.first, connectedUsers));
      //%print(
      //   '(N2069)${cachedHyperbookList.last.hyperbook!.title}*${connectedUsers.length}#${cachedHyperbookList.last.connectedUserList!.length}');
    } else {
      cachedHyperbookList.add(CachedHyperbook(hyperbook, null, []));
    }
    print('(N2061-3)${hyperbookList.length}');
    //%print('(N2063)${0}');
  }
  //updateReadReferences(hyperbook, chapterList, true);
  cachedReadReferenceList.clear();
  //cachedReadReferenceList = await queryReadReferencesRecordOnce(parent: user);
  //%print('(N2070)');
  //for(VisibleHyperbook v in visibleHyperbookList){
  //  //%print('(N2071)${v.hyperbook}&&&&&&&&&&${v.connectedUser}');
  //}
  hyperbookCacheValid = true;
}

Future<void> setCachedChapterList(DocumentReference hyperbook) async {
  currentCachedChapterList = await queryChaptersRecordOnce(parent: hyperbook);
}

Future<void> setCachedHyperbookAndChapterList(
    DocumentReference hyperbook) async {
  for (CachedHyperbook v in cachedHyperbookList) {
    if (v.hyperbook!.reference == hyperbook) {
      currentCachedHyperbook = v;
      await setCachedChapterList(hyperbook);
      break;
    }
  }
}

void setCachedHyperbook(DocumentReference hyperbook) {
  for (CachedHyperbook v in cachedHyperbookList) {
    if (v.hyperbook!.reference == hyperbook) {
      currentCachedHyperbook = v;
      break;
    }
  }
}

void setCachedConnectedUsersList(DocumentReference hyperbook) {
  for (CachedHyperbook v in cachedHyperbookList) {
    if (v.hyperbook!.reference == hyperbook) {
      currentCachedConnectedUsers = v.connectedUserList;
      //%print('(N3210)${currentCachedConnectedUsers.length}');
      break;
    }
  }
}

void updateCachedConnectedUserStatus(
    DocumentReference connectedUser, String newStatus) {
  for (int i = 0; i < currentCachedConnectedUsers.length; i++) {
    if (connectedUser == currentCachedConnectedUsers[i].reference) {
      currentCachedConnectedUsers[i].status = newStatus;
    }
    ;
  }
}
*/*/
const kIconDepreciated = Icon(Icons.thumb_down);
const kIconInfoStart = Icon(Icons.help_center_rounded);
const kIconInfoStartWhite =
Icon(Icons.help_center_rounded, color: Colors.white);
const kIconNotVisited = Icon(Icons.visibility_off);
const kIconVisited = Icon(Icons.battery_0_bar);
const kIconPariallyRead = Icon(Icons.battery_3_bar);
const kIconFullyRead = Icon(Icons.battery_full);
const kIconHighlighted = Icon(Icons.highlight);
const kIconChooseChapterState = Icon(Icons.palette);
const kIconChooseChapterStateWhite = Icon(Icons.palette, color: Colors.white);
const kIconHyperbookMap = Icon(Icons.share);
const kIconHyperbookMapWhite = Icon(Icons.share, color: Colors.white);
const kIconEditChapter = Icon(Icons.edit_note);
const kIconEditChapterWhite = Icon(Icons.edit_note, color: Colors.white);
const kIconPostComment = Icon(Icons.comment);
const kIconPostCommentWhite = Icon(Icons.comment, color: Colors.white);
const kIconReadChapter = Icon(Icons.visibility);
const kIconArrowForward = Icon(Icons.arrow_forward_ios);

const kIconSettings = Icon(Icons.settings);
final kIconSettingsWhite = Icon(Icons.settings, color: Colors.white);
const kIconBackArrow = Icon(Icons.arrow_back);
const kIconDelete = Icon(Icons.delete);
const kIconTelephone = Icon(Icons.call_rounded);
const kIconVisible = Icon(Icons.visibility_outlined);
const kIconNotVisible = Icon(Icons.visibility_off_outlined);
const kIconList = Icon(Icons.list_alt);
const kIconRequestsOutstanding = Icon(Icons.star);
const kIconRequestsOutstandingRed = Icon(Icons.star, color: Colors.red);
const kIconRequest = Icon(Icons.local_library);
const kIconTutorial = Icon(Icons.school);
const kIconTutorialWhite = Icon(Icons.school, color: Colors.white);
final Widget kIconTutorialReverse =
Container(child: Icon(Icons.school), color: Colors.white);
const kIconLogin = Icon(Icons.login);
const kIconLoginWhite = Icon(Icons.login, color: Colors.white);
final Widget kIconLoginReverse =
Container(child: Icon(Icons.login), color: Colors.white);
const kIconProfile = Icon(Icons.person);
const kIconProfileWhite = Icon(Icons.person, color: Colors.white);
final Widget kIconProfileReverse =
Container(child: Icon(Icons.person), color: Colors.white);
const kIconHyperbooks = Icon(Icons.folder_copy);
const kIconHyperbooksWhite = Icon(Icons.folder_copy, color: Colors.white);
final Widget kIconHyperbooksReverse =
Container(child: Icon(Icons.folder_copy), color: Colors.white);
const kIconSave = Icon(Icons.save);

ScrollController? hyperbookDisplayscrollController;

enum HyperbookVisibiliy {
  visibleToAll,
  visibleToReadersAndWriters,
  VisibleOnlyToModerator,
  TitleAndBlurbVisible
}

const kRoleNone = 'None';
const kRoleObserver = 'Observer';
const kRoleReader = 'Reader';
const kRoleReviewer = 'Reviewer';
const kRoleContributor = 'Contributor';
const kRoleEditor = 'Editor';
const kRoleAuthor = 'Author';

const List<String> kRoleList = [
  kRoleNone,
  kRoleObserver,
  kRoleReader,
  kRoleReviewer,
  kRoleContributor,
  kRoleEditor
];
/*
class HyperbookType {
  HyperbookType(
      this.typeNumber,
      this.name,
      this.hyperbookVisibleToAll,
      this.hyperbookVisibleToReaders,
      this.hyperbookVisibleToWriters,
      this.requestButtonsVisibleToAll,
      this.writersCanEditOwnChapters,
      this.writerCanEditAllChapters, //????
      this.moderatorMustInviteReaders,
      this.moderatorMustInviteWriters,
      this.readersCanRequest,
      this.writersCanRequest,
      this.hyperbookVisibleToAllPlusLoggedOut,
      );
  int typeNumber = 0; //1
  String name = ''; //2
  bool hyperbookVisibleToAll = false; //3
  bool hyperbookVisibleToReaders = false; //4
  bool hyperbookVisibleToWriters = false; //5
  bool requestButtonsVisibleToAll = false; //6
  bool writersCanEditOwnChapters = false; //7
  bool writerCanEditAllChapters = false; //8
  bool moderatorMustInviteReaders = false; //9
  bool moderatorMustInviteWriters = false; //10
  bool readersCanRequest = false; //11
  bool writersCanRequest = false; //12
  bool hyperbookVisibleToAllPlusLoggedOut = false;
}

const kHItypeNumber = 0;
const kHIname = 1;
const kHIhyperbookVisibleToAll = 2;
const kHIhyperbookVisibleToReaders = 3;
const kHIhyperbookVisibleToWriters = 4;
const kHIrequestButtonsVisibleToAll = 5;
const kHIwritersCanEditOwnChapters = 6;
const kHIwriterCanEditAllChapters = 7;
const kHImoderatorMustInviteReaders = 8;
const kHImoderatorMustInviteWriters = 9;
const kHIreadersCanRequest = 10;
const kHIwritersCanRequest = 11;
const kHIhyperbookVisibleToAllPlusLoggedOut = 12;

const bool _t = true;
const bool _f = false;

const kHyperbookTutorialTypeNumber = 101;
const kHiddenTypeNumber = 102;

final List<HyperbookType> kHyperbookTypes = [
  //.............................1.......2...3...4...5...6...7...8...9..10..11..12
  HyperbookType(0, '', _f, _t, _t, _f, _t, _f, _t, _t, _f, _f, _f),
  HyperbookType(
      1, 'Discussion Group', _f, _t, _t, _f, _t, _f, _t, _t, _f, _f, _f),
  HyperbookType(
      2, 'Collaborative Document', _f, _t, _t, _f, _t, _t, _t, _t, _f, _f, _f),
  HyperbookType(3, 'Open forum', _t, _t, _t, _t, _t, _f, _f, _t, _f, _t, _f),
  HyperbookType(
      4, 'Open for Comments', _t, _t, _t, _t, _t, _f, _f, _f, _t, _t, _f),
  HyperbookType(
      5, 'Frozen Document', _t, _t, _t, _f, _f, _f, _f, _f, _f, _f, _f),
  HyperbookType(
      6, 'Closed Document', _f, _t, _t, _f, _f, _f, _t, _f, _f, _f, _f),
  HyperbookType(kHyperbookTutorialTypeNumber, 'Hyperbook Tutorial', _t, _t, _t,
      _f, _f, _f, _t, _f, _f, _f, _t),
  HyperbookType(
      kHiddenTypeNumber, 'Hidden', _f, _f, _f, _f, _f, _f, _f, _f, _f, _f, _f),
];
const kMaxUserHyperbookType = 7;

Map<String, Map<int, bool>> hyperbookIsVisible = {
  '' /*     */ : /*     */ {
    0: _f,
    1: _f,
    2: _f,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _t,
    102: _f
  },
  kRoleReader: /*     */ {
    0: _f,
    1: _t,
    2: _t,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
  kRoleReviewer: /*   */ {
    0: _f,
    1: _t,
    2: _t,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
  kRoleContributor: /**/ {
    0: _f,
    1: _t,
    2: _t,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
  kRoleEditor: /*     */ {
    0: _f,
    1: _t,
    2: _t,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
  kRoleAuthor: /*     */ {
    0: _f,
    1: _t,
    2: _t,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
};

Map<String, Map<int, bool>> readAllowed = {
  '' /*     */ : /*     */ {
    0: _f,
    1: _f,
    2: _f,
    3: _t,
    4: _t,
    5: _t,
    6: _t,
    101: _t,
    102: _f
  },
  kRoleReader: /*     */ {
    0: _f,
    1: _t,
    2: _t,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
  kRoleReviewer: /*   */ {
    0: _f,
    1: _t,
    2: _t,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
  kRoleContributor: /**/ {
    0: _f,
    1: _t,
    2: _t,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
  kRoleEditor: /*     */ {
    0: _f,
    1: _t,
    2: _t,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
  kRoleAuthor: /*     */ {
    0: _f,
    1: _t,
    2: _t,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
};

Map<String, Map<int, bool>> writeAllowed = {
  '' /*     */ : /*     */ {
    0: _f,
    1: _f,
    2: _f,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _t,
    102: _f
  },
  kRoleReader: /*     */ {
    0: _f,
    1: _f,
    2: _f,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
  kRoleReviewer: /*   */ {
    0: _f,
    1: _f,
    2: _f,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
  kRoleContributor: /**/ {
    0: _f,
    1: _f,
    2: _f,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
  kRoleEditor: /*     */ {
    0: _f,
    1: _t,
    2: _t,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
  kRoleAuthor: /*     */ {
    0: _f,
    1: _t,
    2: _t,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
};

Map<String, Map<int, bool>> commentAllowed = {
  '' /*     */ : /*     */ {
    0: _f,
    1: _f,
    2: _f,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _t,
    102: _f
  },
  kRoleReader: /*     */ {
    0: _f,
    1: _f,
    2: _f,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
  kRoleReviewer: /*   */ {
    0: _f,
    1: _t,
    2: _t,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
  kRoleContributor: /**/ {
    0: _f,
    1: _t,
    2: _t,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
  kRoleEditor: /*     */ {
    0: _f,
    1: _t,
    2: _t,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
  kRoleAuthor: /*     */ {
    0: _f,
    1: _t,
    2: _t,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
};

Map<String, Map<int, bool>> insertLinkAllowed = {
  '' /*     */ : /*     */ {
    0: _f,
    1: _f,
    2: _f,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _t,
    102: _f
  },
  kRoleReader: /*     */ {
    0: _f,
    1: _f,
    2: _f,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
  kRoleReviewer: /*   */ {
    0: _f,
    1: _f,
    2: _f,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
  kRoleContributor: /**/ {
    0: _f,
    1: _t,
    2: _f,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
  kRoleEditor: /*     */ {
    0: _f,
    1: _t,
    2: _f,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
  kRoleAuthor: /*     */ {
    0: _f,
    1: _t,
    2: _f,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
};

Map<String, Map<int, bool>> canRequest = {
  '' /*     */ : /*     */ {
    0: _f,
    1: _f,
    2: _f,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _t,
    102: _f
  },
  kRoleReader: /*     */ {
    0: _f,
    1: _f,
    2: _f,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
  kRoleReviewer: /*   */ {
    0: _f,
    1: _f,
    2: _f,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
  kRoleContributor: /**/ {
    0: _f,
    1: _t,
    2: _f,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
  kRoleEditor: /*     */ {
    0: _f,
    1: _t,
    2: _f,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
  kRoleAuthor: /*     */ {
    0: _f,
    1: _t,
    2: _f,
    3: _f,
    4: _f,
    5: _f,
    6: _f,
    101: _f,
    102: _f
  },
};

HyperbookType getHyperbookType(int type) {
  for (HyperbookType ht in kHyperbookTypes) {
    if (ht.typeNumber == type) {
      return ht;
    }
  }
  return kHyperbookTypes[0];
}

void invalidateHyperbookCache() async {
  hyperbookCacheValid = false;
  await loadCachedHyperbookLists(currentUserReference!/*, fromCache: false*/);
}



bool hyperbookCacheValid = false;
bool coonectedUsersCacheValid = false;
List<CachedHyperbook> cachedHyperbookList = [];
List<ReadReferencesRecord> cachedReadReferenceList = [];
CachedHyperbook? currentCachedHyperbook;
List<ChaptersRecord> currentCachedChapterList = [];
ChaptersRecord? currentCachedChapter;
ReadReferencesRecord? currentCachedReadRecord;
List<ConnectedUsersRecord> currentCachedConnectedUsers = [];

 */