import 'appwrite_interface.dart';
import 'app_state.dart';

class HyperbookLocalDB {
  HyperbookLocalDB({this.hyperbook});

  HyperbooksRecord? hyperbook;
  List<ChaptersRecord> chapterList = [];
  List<ReadReferencesRecord> readReferenceList = [];
  List<ConnectedUsersRecord> connectedUserList = [];
  int? workingChapterIndex;
  int? workingReadReferenceIndex;
  int? workingConnectedUserIndex;
}

class LocalDB {
  List<HyperbookLocalDB> hyperbooklocalDBList = [];
  int? workingHyperbookIndex;
  bool hyperbooklocalDBValid = false;

  int getHyperbookLocalDBlength(){
    return hyperbooklocalDBList.length;
  }

  List<HyperbooksRecord> getHyperbookList(){
    List<HyperbooksRecord> hList = [];
    for(int i = 0; i < getHyperbookLocalDBlength(); i++){
      hList.add(hyperbooklocalDBList[i].hyperbook!);
    }
    return hList;
  }

  Future<void> loadLocalDB({required DocumentReference? user}) async {
    if (hyperbooklocalDBValid) return;
    hyperbooklocalDBList.clear();
    print('(N13A)${client!.endPoint}');
    // appwriteDatabases = Databases(client!);

    List<HyperbooksRecord> hh = await listHyperbookList();
    print('(N13B)${hh.length}');
    for (int i = 0; i < hh.length; i++) {
      hyperbooklocalDBList.add(HyperbookLocalDB(hyperbook: hh[i]));
      hyperbooklocalDBList[i].chapterList =
          await listChaptersList(parent: hh[i].reference);
      hyperbooklocalDBList[i].readReferenceList =
          await listReadReferencsList(hyperbook: hh[i].reference, parent: user);
      hyperbooklocalDBList[i].connectedUserList =
          await listConnectedUsersList(parent: hh[i].reference, user: null);

      print('(N71)${hyperbooklocalDBList.length}');
    }
    if (hyperbooklocalDBList.isNotEmpty) {
      workingHyperbookIndex = 0;
      hyperbooklocalDBValid = true;
    }
  }

  int? getHyperbookIndex(DocumentReference hyperbook) {
    for (int i = 0; i < hyperbooklocalDBList.length; i++) {
      if (hyperbooklocalDBList[i].hyperbook!.reference!.path ==
          hyperbook.path) {
        return i;
      }
    }
  }

  void setWorkingHyperbook(DocumentReference hyperbook) {
    workingHyperbookIndex = getHyperbookIndex(hyperbook);
  }

  HyperbooksRecord getWorkingHyperbook() {
    return hyperbooklocalDBList[workingHyperbookIndex!].hyperbook!;
  }

  void setTutorialAsWorkingHyperbook() {
    for (int i = 0; i < hyperbooklocalDBList.length; i++) {
      print('<SU2>${hyperbooklocalDBList[i].hyperbook!.title}');
      if (hyperbooklocalDBList[i].hyperbook!.title == 'Hyperbook Tutorial') {
        workingHyperbookIndex = i;
        print('<SU3>${i}++++${hyperbooklocalDBList[i].hyperbook!.reference!
            .path}');
        break;
      }
    }
  }

  HyperbooksRecord hyperbookFromIndex(int? i) {
    return hyperbooklocalDBList[i!].hyperbook!;
  }

  HyperbooksRecord workingHyperbook() {
    return hyperbookFromIndex(workingHyperbookIndex);
  }

  List<ChaptersRecord> workingChapterList() {
    return hyperbooklocalDBList[workingHyperbookIndex!].chapterList;
  }

  void createLocalDBChapter({String? title, DocumentReference? hyperbook}) async {
    ChaptersRecord createdChapter = await createChapter(
      title: title,
      body: '',
      author: currentUser!.reference,
      xCoord: kIntroductionChapterXCoord,
      yCoord: kIntroductionChapterYCoord,
      createdTime: DateTime.now(),
      modifiedTime: DateTime.now(),
      parent: hyperbook,
      authorDisplayName: currentUser!.displayName,
    );
    int? hyperbookIndex = getHyperbookIndex(hyperbook!);
    hyperbooklocalDBList[hyperbookIndex!].chapterList.add(createdChapter);
  }

  void createLocalDBConnectedUser({DocumentReference? hyperbook, DocumentReference? user, String? role, String? displayName}) async {
    ConnectedUsersRecord createdConnectedUser = await createConnectedUser(
      user: user,
      status: role,
      displayName: displayName,
      requesting: '',
      parent: hyperbook,
      nodeSize: kDefaultNodeSize,
    );
    int? hyperbookIndex = getHyperbookIndex(hyperbook!);
    hyperbooklocalDBList[hyperbookIndex!].connectedUserList.add(
        createdConnectedUser);
  }


  Future<HyperbookLocalDB> createLocalDBHyperbook(String title) async {
    HyperbooksRecord createdHyperbook = await createHyperbook(
      moderator: currentUser!.reference,
      title: title,
      blurb: '',
      startChapter: DocumentReference(path: '0'),
      nonMemberRole: kRoleNone,
      moderatorDisplayName: currentUser!.displayName,
      createdTime: DateTime.now(),
      modifiedTime: DateTime.now(),
    );
    HyperbookLocalDB hyperbookLocalDB = HyperbookLocalDB(hyperbook: createdHyperbook);
    hyperbooklocalDBList.add(hyperbookLocalDB);
    createLocalDBChapter(title: 'Introduction', hyperbook: createdHyperbook.reference);
    createLocalDBConnectedUser(hyperbook: createdHyperbook!.reference, user: currentUser!.reference, role: kRoleModerator, displayName: currentUser!.displayName);
    int hyperbookIndex = getHyperbookIndex(createdHyperbook.reference!)!;
    await updateDocument(
      collection: hyperbooksRef,
      document: createdHyperbook!.reference,
      data: {'startChapter': hyperbooklocalDBList[hyperbookIndex].hyperbook!.reference!.path},
    );
    print('(N4001)${hyperbooklocalDBList[hyperbookIndex].hyperbook!.startChapter!.path}&&&${createdHyperbook}');
    return hyperbookLocalDB;
  }

  List<String> getHyperbookStringList(HyperbookStringParameters hsp) {
    // DocumentReference h = hyperbook ?? workingHyperbook().reference!;
    List<String> result = [];
    for (int i = 0; i < hyperbooklocalDBList.length; i++) {
      switch (hsp) {
        case HyperbookStringParameters.reference:
          result.add(hyperbooklocalDBList[i].hyperbook!.reference!.path!);
          break;
        case HyperbookStringParameters.moderator:
          result.add(hyperbooklocalDBList[i].hyperbook!.moderator!.path!);
          break;
        case HyperbookStringParameters.title:
          result.add(hyperbooklocalDBList[i].hyperbook!.title!);
          break;
        case HyperbookStringParameters.blurb:
          result.add(hyperbooklocalDBList[i].hyperbook!.blurb!);
          break;
        case HyperbookStringParameters.startChapter:
          result.add(hyperbooklocalDBList[i].hyperbook!.startChapter!.path!);
          break;
        case HyperbookStringParameters.nonMemberRole:
          result.add(hyperbooklocalDBList[i].hyperbook!.nonMemberRole!);
          break;
        case HyperbookStringParameters.moderatorDisplayName:
          result.add(hyperbooklocalDBList[i].hyperbook!.moderatorDisplayName!);
          break;
      }
    }
    return result;
  }

  HyperbookLocalDB? selectHyperbookDB(
      {HyperbookStringParameters? hsp, String? param}) {
    List<String> paramList = getHyperbookStringList(hsp!);
    for (int i = 0; i < paramList.length; i++) {
      if (paramList[i] == param) {
        return hyperbooklocalDBList[i];
      }
    }
  }

  List<ConnectedUsersRecord> getConnectedUserList(DocumentReference hyperbook){
    int hyperbookIndex = getHyperbookIndex(hyperbook)!;
    return hyperbooklocalDBList[hyperbookIndex].connectedUserList;
  }

  dumpLocalDB() {
    print('(LD_workingIndex)${workingHyperbookIndex}');
    print('(LD_length)${hyperbooklocalDBList.length}');
    for (int i = 0; i < hyperbooklocalDBList.length; i++) {
      print('(LD_hyperbook)${i},${hyperbooklocalDBList[i].hyperbook!.title}');
      print('(LD_Chapters)${i},${hyperbooklocalDBList[i].chapterList.length}');
      print(
          '(LD_ReadReferences)${i},${hyperbooklocalDBList[i].readReferenceList.length}');
      print(
          '(LD_ConnectedUsers)${i},${hyperbooklocalDBList[i].chapterList.length}');
    }
  }
}

enum HyperbookStringParameters {
  reference,
  moderator,
  title,
  blurb,
  startChapter,
  nonMemberRole,
  moderatorDisplayName,
}
