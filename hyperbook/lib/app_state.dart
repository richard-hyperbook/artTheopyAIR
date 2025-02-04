import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/backend/push_notifications/push_notifications_util.dart';

import '/backend/backend.dart';
import 'flutter_flow/flutter_flow_util.dart';
import 'package:hyperbook/custom_code/widgets/permissions.dart';
import '../../flutter_flow/random_data_util.dart' as random_data;

final int versionNumber = 69;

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
          prefs.getString('ff_introductionHyperbook')?.ref ??
              _introductionHyperbook;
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

  List<DocumentReference> _chaptersRead = <DocumentReference<Object?>>[];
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
      <DocumentReference<Object?>>[];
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

  HyperbookType? _chosenHyperbookType;
  HyperbookType? get chosenHyperbookType => _chosenHyperbookType;
  set chosenHyperbookType(HyperbookType? value) {
    _chosenHyperbookType = value;
  }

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
        ? prefs.setString('ff_introductionHyperbook', value.path)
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

enum HyperbookVisibiliy {
  visibleToAll,
  visibleToReadersAndWriters,
  VisibleOnlyToModerator,
  TitleAndBlurbVisible
}

const kRoleReader = 'Reader';
const kRoleContributor = 'Contributor';
const kRoleReviewer = 'Reviewer';
const kRoleEditor = 'Editor';
const kRoleAuthor = 'Author';

const List<String> kRoleList = [
  '',
  kRoleReader,
  kRoleContributor,
  kRoleReviewer,
  kRoleEditor
];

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
      4, 'Open for Comments', _t, _t, _t, _t, _t, _f, _f, _f, _f, _f, _f),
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

HyperbookType getHyperbookType(int type) {
  for (HyperbookType ht in kHyperbookTypes) {
    if (ht.typeNumber == type) {
      return ht;
    }
  }
  return kHyperbookTypes[0];
}

bool isHyperbookVisible(DocumentReference? user, HyperbooksRecord? hyperbook) {
  //+print('(N401)${user}');
  if (user == null) return true;
  if (hyperbook == null) return true;
  HyperbookType hyperbookType = getHyperbookType(hyperbook.type);
  print('(N700)${hyperbook.type}%${hyperbookType.name}');
  if (hyperbookType.hyperbookVisibleToAll) return true;
  if (hyperbook.moderator == user) return true;
  bool found = false;
  for (var readReference in readReferenceList) {
    if (hyperbook.reference == readReference.hyperbook) {
      if (hyperbookType.hyperbookVisibleToReaders) {
        if (user == readReference.canRead) {
          found = true;
          break;
        }
        if (hyperbookType.hyperbookVisibleToWriters) {
          if ((user == readReference.canWrite) ||
              ((user == readReference.canComment))) {
            found = true;
            break;
          }
        }
      }
    }
  }
  return found;
}

bool isUserTheModerator(DocumentReference user, HyperbooksRecord hyperbook) {
  //+print('(N403)${user}');
  return (hyperbook.moderator == user);
}

bool canUserReadHyperbook(DocumentReference? user,
    List<ReadReferencesRecord>? readReferences, HyperbooksRecord? hyperbook) {
  // //+print('(N404A)${user}');
  HyperbookType hyperbookType = getHyperbookType(hyperbook!.type);
  if (user == null) return hyperbookType.hyperbookVisibleToAllPlusLoggedOut;
  if (readReferences == null) return true;
  if (hyperbook == null) return true;
  if (hyperbook.moderator == user) return true;
  bool found = false;
  bool foundReadReference = false;
  print('(N404B)');
  for (var readReference in readReferences) {
    print('(N404C)${readReference}');
    if (hyperbook.reference == readReference.hyperbook) {
      foundReadReference = true;
      print('(N404D)${hyperbookType}');
      if (hyperbookType.hyperbookVisibleToReaders) {
        print('(N404E)${readReference.canRead}');
        if (readReference.canRead) {
          found = true;
          break;
        }
        print('(N404F)${readReference.canWrite}');
        if (hyperbookType.hyperbookVisibleToWriters) {
          if ((readReference.canWrite) || ((readReference.canComment))) {
            found = true;
            break;
          }
        }
      }
    }
  }
  print('(N405)${found}');
  if (found) {
    return true;
  } else {
    if (foundReadReference) {
      return false;
    } else {
      return true; // readReferences to this hyperbook are missing
    }
  }
  return found;
}

bool canUserRequestHyperbook(DocumentReference? user,
    List<ReadReferencesRecord>? readreferences, HyperbooksRecord? hyperbook) {
  print('(N406)${user}');
  if (user == null) return false;
  if (readreferences == null) return true;
  if (hyperbook == null) return true;
  HyperbookType hyperbookType = getHyperbookType(hyperbook.type);
  if (hyperbook.moderator == user) return false;
  bool found = false;
  for (var readReference in readreferences) {
    if (hyperbook.reference == readReference.hyperbook) {
      if (hyperbookType.requestButtonsVisibleToAll) {
        found = true;
        break;
      }
    }
  }
  print('(N407)${found}');
  return found;
}

bool OLDcanUserWriteChapter(
    DocumentReference? user,
    List<ReadReferencesRecord>? readreferences,
    HyperbooksRecord? hyperbook,
    ChaptersRecord? chapter) {
  //+print('(N408)${user}');
  if (user == null) return false;
  HyperbookType hyperbookType = getHyperbookType(hyperbook!.type);
  if (readreferences == null) return true;
  if (hyperbook == null) return true;
  if (!canUserReadHyperbook(user, readreferences, hyperbook)) return false;
  if (hyperbook.moderator == user) return true;
  bool found = false;
  for (var readReference in readreferences) {
    if ((hyperbook.reference == readReference.hyperbook) &&
        (chapter!.reference == readReference.chapter)) {
      if (hyperbookType.hyperbookVisibleToWriters) {
        if (user == readReference.canWrite) {
          found = true;
          break;
        }
      }
    }
  }
  //+print('(N409B)${found}');
  return found;
}

bool canUserWriteChapter(
    DocumentReference? user,
    List<ReadReferencesRecord>? readReferences,
    HyperbooksRecord? hyperbook,
    ChaptersRecord? chapter) {
  //+print('(N408)${user}');
  HyperbookType hyperbookType = getHyperbookType(hyperbook!.type);
  if (user == null) return false;
  if (readReferences == null) return true;
  if (hyperbook == null) return true;
  if (!canUserReadHyperbook(user, readReferences, hyperbook)) return false;
  if (hyperbook.moderator == user) return true;
  bool found = false;
  bool canWrite = false;
  for (var readReference in readReferences) {
    if ((hyperbook.reference == readReference.hyperbook) &&
        (chapter!.reference == readReference.chapter)) {
      if (hyperbookType.hyperbookVisibleToReaders) {
        found = true;
        if (user == readReference.canWrite) {
          canWrite = true;
        }
        break;
      }
    }
  }
  if (!found) {
    createReadReference(hyperbook.reference,
        chapter!); // deliberately not waiting for readReference to be created
    String role = currentConnectedUsersRecord!.status;
    return ((role != null) &&
        ((role == kRoleEditor) ||
            (role == kRoleContributor) ||
            (role == kRoleAuthor)));
  }
  //+print('(N409A)${found}');
  return canWrite;
}

bool canUserDeleteChapter(
    DocumentReference? user,
    List<ReadReferencesRecord>? readReferences,
    HyperbooksRecord? hyperbook,
    ChaptersRecord? chapter) {
  //+print('(N408)${user}');
  HyperbookType hyperbookType = getHyperbookType(hyperbook!.type);
  if (user == null) return false;
  if (readReferences == null) return true;
  if (hyperbook == null) return true;
  if (!canUserReadHyperbook(user, readReferences, hyperbook)) return false;
  if (hyperbook.moderator == user) return true;
  if (chapter!.author == user) return true;
  return false;
}

bool canUserInsertLinkChapter(
    DocumentReference? user,
    List<ReadReferencesRecord>? readreferences,
    HyperbooksRecord? hyperbook,
    ChaptersRecord? chapter) {
  //+print('(N408)${user}');
  if (user == null) return false;
  HyperbookType hyperbookType = getHyperbookType(hyperbook!.type);
  if (readreferences == null) return true;
  if (hyperbook == null) return true;
  if (!canUserReadHyperbook(user, readreferences, hyperbook)) return false;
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
  //+print('(N409C)${found}');
  return found;
}

Future<void>? updateReadReferences(
  DocumentReference hyperbookReference,
  List<ChaptersRecord> chapters,
  bool isRequestingReader, // if false the isRequestingWriter
) async {
  //+print('(N260)${currentUserReference}?????${hyperbookReference}¤${chapters}');
  for (var chapter in chapters) {
    //+print('(N261)${hyperbookReference}¤${chapter.reference}');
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
      canRead: true,
      canWrite: !isRequestingReader,
      canComment: !isRequestingReader,
      xCoord: chapter.xCoord,
      yCoord: chapter.yCoord,
    );
    //+print('(N262)${readReferences}¤${readReferenceCreateData}');
    if (readReferences.length == 0) {
      await ReadReferencesRecord.createDoc(currentUserReference!)
          .set(readReferenceCreateData);
      print('(N213)${readReferenceCreateData}');
    } else {
      DocumentReference firstReadReference = readReferences[0].reference;
      //  await firstReadReference.update(readReferenceCreateData);
      //print('(N214)${readReferenceCreateData}');
    }
  }
}

Future<void>? createMissingReadReferences(
  HyperbooksRecord hyperbook,
  bool canWrite,
  bool canComment,
) async {
  print('(N900)${currentUserReference}?????${hyperbook}');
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
    print('(N901)${hyperbook}¤${chapter.reference}');
    final Map<String, dynamic> readReferenceCreateData =
        createReadReferencesRecordData(
      chapter: chapter.reference,
      hyperbook: hyperbook.reference,
      readStateIndex: 1,
      canRead: true,
      canWrite: canWrite,
      canComment: canComment,
      xCoord: chapter.xCoord,
      yCoord: chapter.yCoord,
    );
    print('(N902)${readReferenceCreateData}');
    await ReadReferencesRecord.createDoc(currentUserReference!)
        .set(readReferenceCreateData);
    print('(N903)');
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
    //+print('(N273)${connectedUsersCreateData}');
  } else {
    if (connectedUsers[0].status == 'Reader') {
      connectedUsersCreateData['status'] = 'Reader - Requesting Writer';
    }
    DocumentReference firstConnectedUser = connectedUsers[0].reference;
    await firstConnectedUser.update(connectedUsersCreateData);
  }
}

Future<void> updateConnectedUsersWithRequestedRole(
  DocumentReference hyperbookReference,
  String requestedRole,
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
    //+print('(N273)${connectedUsersCreateData}');
  } else {
    DocumentReference firstConnectedUser = connectedUsers[0].reference;
    await firstConnectedUser.update(connectedUsersCreateData);
  }
}

//***********************************************************

Future<ChaptersRecord>? createChapter(
  String? title,
  String? body,
) async {
  print('(N885)${title}');
  final Map<String, dynamic> chaptersCreateData = createChaptersRecordData(
    title: title,
    body: body,
    xCoord: random_data.randomDouble(20, 400),
    yCoord: random_data.randomDouble(20, 500),
    author: currentUserReference,
  );
  print('(N91)${chaptersCreateData}');
  DocumentReference doc =
      ChaptersRecord.createDoc(FFAppState().currentHyperbook!);
  await doc.set(chaptersCreateData);
  ChaptersRecord chapterJustCreated =
      ChaptersRecord.getDocumentFromData(chaptersCreateData, doc);
  print('(N892)${doc}');
  print('(N893)$chapterJustCreated');
  return chapterJustCreated;
}

Future<void> createReadReference(
  DocumentReference hyperbook,
  ChaptersRecord chapter,
) async {
  bool canRead = false;
  bool canWrite = false;
  bool canComment = false;
  bool canInsertLink = false;
  String role = kRoleReader;
  if (currentConnectedUsersRecord != null) {
    role = currentConnectedUsersRecord!.status;
  }
  if (chapter.author == currentUserReference) {
    canRead = true;
    canWrite = true;
    canComment = true;
    canInsertLink = true;
    role = kRoleAuthor;
  } else {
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
  }
  final Map<String, dynamic> readReferenceCreateData =
      createReadReferencesRecordData(
    chapter: chapter.reference,
    readStateIndex: 1,
    hyperbook: hyperbook,
    xCoord: chapter.xCoord,
    yCoord: chapter.yCoord,
    role: role,
    canRead: canRead,
    canWrite: canWrite,
    canComment: canComment,
    canInsertLink: canInsertLink,
  );
  await ReadReferencesRecord.createDoc(currentUserReference!)
      .set(readReferenceCreateData);
}

Future<DocumentReference> createConnectedUsersRecord(
    {String? role = kRoleAuthor, DocumentReference? hyperbook}) async {
  final Map<String, dynamic> connectedUsersCreateData =
      createConnectedUsersRecordData(
    user: currentUserReference,
    requesting: '',
    status: role,
    displayName: currentUserDisplayName,
  );
  List<ConnectedUsersRecord> connectedUsers =
      await queryConnectedUsersRecordOnce(
    parent: hyperbook,
    queryBuilder: (Query<Object?> ConnectedUsersRecord) =>
        ConnectedUsersRecord.where('user', isEqualTo: currentUserReference),
  );
  if (connectedUsers.length == 0) {
    await ConnectedUsersRecord.createDoc(hyperbook!)
        .set(connectedUsersCreateData);
//+print('(N273)${connectedUsersCreateData}');
  }
  DocumentReference firstConnectedUser = connectedUsers[0].reference;
  await firstConnectedUser.update(connectedUsersCreateData);
  return firstConnectedUser;
}

Future<DocumentReference> getOrCreateConnectedUsersRecord(
    {String? role = kRoleAuthor, DocumentReference? hyperbook}) async {
  List<ConnectedUsersRecord> connectedUsers;
  connectedUsers = await queryConnectedUsersRecordOnce(
    parent: hyperbook,
    queryBuilder: (Query<Object?> ConnectedUsersRecord) =>
        ConnectedUsersRecord.where('user', isEqualTo: currentUserReference),
  );
  if (connectedUsers.length == 0) {
    createConnectedUsersRecord(role: role, hyperbook: hyperbook);
    connectedUsers = await queryConnectedUsersRecordOnce(
        parent: hyperbook,
        queryBuilder: (Query<Object?> ConnectedUsersRecord) =>
            ConnectedUsersRecord.where('user',
                isEqualTo: currentUserReference));
  }
  return connectedUsers[0].reference;
}

Future<void> setHyperbookPermissions(DocumentReference hyperbook,
    String requestedRole, ConnectedUsersRecord connectedUser) async {
  List<ChaptersRecord> chapters =
      await queryChaptersRecordOnce(parent: hyperbook);
  for (ChaptersRecord chapter in chapters) {
    bool canRead = false;
    bool canWrite = false;
    bool canComment = false;
    bool canInsertLink = false;
    String role = requestedRole;
    for (ReadReferencesRecord readReference in currentReadReferences) {
      if (chapter.reference == readReference.chapter) {
        if (chapter.author == currentUserReference) {
          canRead = true;
          canWrite = true;
          canComment = true;
          canInsertLink = true;
          role = kRoleAuthor;
        } else {
          switch (requestedRole) {
            //const List<String> kRoleList = ['', kRoleReader, kRoleContribuor, kRoleReviewer,
            //kRoleEditor];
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
        }
        final Map<String, dynamic> readReferenceCreateData =
            createReadReferencesRecordData(
          canRead: canRead,
          canWrite: canWrite,
          canComment: canComment,
          canInsertLink: canInsertLink,
          role: role,
        );
        await readReference.reference.update(readReferenceCreateData);
      }
    }
  }
  final Map<String, dynamic> connectedUsersCreateData =
      createConnectedUsersRecordData(
    user: currentUserReference,
    requesting: '',
    status: requestedRole,
    displayName: currentUserDisplayName,
  );
  await connectedUser.reference.update(connectedUsersCreateData);
}

bool canUserReadChapter(
    {DocumentReference? user,
    List<ReadReferencesRecord>? readReferences,
    HyperbooksRecord? hyperbook,
    ChaptersRecord? chapter}) {
  //+print('(N408)${user}');
  HyperbookType hyperbookType = getHyperbookType(hyperbook!.type);
  if (user == null) return hyperbookType.hyperbookVisibleToAllPlusLoggedOut;
  if (readReferences == null) return true;
  if (hyperbook == null) return true;
  if (!canUserReadHyperbook(user, readReferences, hyperbook)) return false;
  if (hyperbook.moderator == user) return true;
  bool found = false;
  bool canRead = false;
  for (var readReference in readReferences) {
    if ((hyperbook.reference == readReference.hyperbook) &&
        (chapter!.reference == readReference.chapter)) {
      if (hyperbookType.hyperbookVisibleToReaders) {
        found = true;
        if (user == readReference.canRead) {
          canRead = true;
        }
        break;
      }
    }
  }
  if (!found) {
    createReadReference(hyperbook.reference,
        chapter!); // deliberately not waiting for readReference to be created
    return (currentConnectedUsersRecord!.status != null);
  }
  //+print('(N409A)${found}');
  return canRead;
}

bool canUserCommentChapter(
    DocumentReference? user,
    List<ReadReferencesRecord>? readreferences,
    HyperbooksRecord? hyperbook,
    ChaptersRecord? chapter) {
  //+print('(N408)${user}');

  bool canRead = canUserReadChapter(
    user: user,
    readReferences: readreferences,
    hyperbook: hyperbook,
    chapter: chapter,
  );
  if (!canRead) {
    return false;
  }
  if ((currentConnectedUsersRecord!.status == kRoleReviewer) ||
      (currentConnectedUsersRecord!.status == kRoleContributor) ||
      (currentConnectedUsersRecord!.status == kRoleAuthor)) {
    return true;
  }
  return false;
}

const double kPhonewWidthThreashold = 650;
const double kIntroductionChapterXCoord = 50;
const double kIntroductionChapterYCoord = 50;
