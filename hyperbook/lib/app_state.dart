import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/backend/push_notifications/push_notifications_util.dart';

import '/backend/backend.dart';
import 'flutter_flow/flutter_flow_util.dart';
import 'package:hyperbook/custom_code/widgets/permissions.dart';

final int versionNumber = 67;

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

const bool _t = true;
const bool _f = false;

final List<HyperbookType> hyperbookTypes = [
  //            1 2                      3  4  5  6  7  8  9 10 11 12
  HyperbookType(0, '', _f, _t, _t, _f, _t, _f, _t, _t, _f, _f),
  HyperbookType(1, 'Discussion Group', _f, _t, _t, _f, _t, _f, _t, _t, _f, _f),
  HyperbookType(
      2, 'Collaborative Document', _f, _t, _t, _f, _t, _t, _t, _t, _f, _f),
  HyperbookType(3, 'Open forum', _t, _t, _t, _t, _t, _f, _f, _t, _f, _t),
  HyperbookType(4, 'Open for Comments', _t, _t, _t, _t, _t, _f, _f, _f, _f, _f),
  HyperbookType(5, 'Frozen Document', _t, _t, _t, _f, _f, _f, _f, _f, _f, _f),
  HyperbookType(6, 'Closed Document', _f, _t, _t, _f, _f, _f, _t, _f, _f, _f),
];

bool isHyperbookVisible(UsersRecord? user, HyperbooksRecord? hyperbook) {
  //+print('(N401)${user}');
  if (user == null) return true;
  if (hyperbook == null) return true;
  HyperbookType hyperbookType = hyperbookTypes[hyperbook.type];
  if (hyperbookType.hyperbookVisibleToAll) return true;
  if (hyperbook.moderator == user.reference) return true;
  bool found = false;
  for (var readReference in readReferenceList) {
    if (hyperbook.reference == readReference.hyperbook) {
      if (hyperbookType.hyperbookVisibleToReaders) {
        if (user.reference == readReference.canRead) {
          found = true;
          break;
        }
        if (hyperbookType.hyperbookVisibleToWriters) {
          if ((user.reference == readReference.canWrite) ||
              ((user.reference == readReference.canComment))) {
            found = true;
            break;
          }
        }
      }
    }
  }
  return found;
}

bool isUserTheModerator(UsersRecord user, HyperbooksRecord hyperbook) {
  //+print('(N403)${user}');
  return (hyperbook.moderator == user.reference);
}

bool canUserReadHyperbook(UsersRecord? user,
    List<ReadReferencesRecord>? readreferences, HyperbooksRecord? hyperbook) {
 // //+print('(N404A)${user}');
  if (user == null) return true;
  if (readreferences == null) return true;
  if (hyperbook == null) return true;
  HyperbookType hyperbookType = hyperbookTypes[hyperbook.type];
  if (hyperbook.moderator == user.reference) return true;
  bool found = false;
 print('(N404B)');
  for (var readReference in readreferences) {
    print('(N404C)${readReference}');
    if (hyperbook.reference == readReference.hyperbook) {
      print('(N404D)${hyperbookType}');
      if (hyperbookType.hyperbookVisibleToReaders) {
        print('(N404E)${readReference.canRead}');
        if (readReference.canRead) {
          found = true;
          break;
        }
        print('(N404F)${readReference.canWrite}');
        if (hyperbookType.hyperbookVisibleToWriters) {
          if ((readReference.canWrite) ||
              ((readReference.canComment))) {
            found = true;
            break;
          }
        }
      }
    }
  }
  print('(N405)${found}');
  return found;
}

bool canUserRequestHyperbook(UsersRecord? user,
    List<ReadReferencesRecord>? readreferences, HyperbooksRecord? hyperbook) {
  //+print('(N406)${user}');
  if (user == null) return true;
  if (readreferences == null) return true;
  if (hyperbook == null) return true;
  HyperbookType hyperbookType = hyperbookTypes[hyperbook.type];
  if (hyperbook.moderator == user.reference) return false;
  bool found = false;
  for (var readReference in readreferences) {
    if (hyperbook.reference == readReference.hyperbook) {
      if (hyperbookType.requestButtonsVisibleToAll) {
        found = true;
        break;
      }
    }
  }
  //+print('(N407)${found}');
  return found;
}

bool canUserReadChapter(
    UsersRecord? user,
    List<ReadReferencesRecord>? readreferences,
    HyperbooksRecord? hyperbook,
    ChaptersRecord? chapter) {
  //+print('(N408)${user}');
  if (user == null) return true;
  if (readreferences == null) return true;
  if (hyperbook == null) return true;
  if (!canUserReadHyperbook(user, readreferences, hyperbook)) return false;
  HyperbookType hyperbookType = hyperbookTypes[hyperbook.type];
  if (hyperbook.moderator == user.reference) return true;
  bool found = false;
  for (var readReference in readreferences) {
    if ((hyperbook.reference == readReference.hyperbook) &&
        (chapter!.reference == readReference.chapter)) {
      if (hyperbookType.hyperbookVisibleToReaders) {
        if (user.reference == readReference.canRead) {
          found = true;
          break;
        }
        if (hyperbookType.hyperbookVisibleToWriters) {
          if ((user.reference == readReference.canWrite) ||
              ((user.reference == readReference.canComment))) {
            found = true;
            break;
          }
        }
      }
    }
  }
  //+print('(N409)${found}');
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
      print('(N214)${readReferenceCreateData}');
    }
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
    //+print('(N274)${connectedUsersCreateData}');
  }
}
