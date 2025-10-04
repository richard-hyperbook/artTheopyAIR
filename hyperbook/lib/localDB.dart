import 'appwrite_interface.dart';

class HyperbookLocalDB {
  HyperbookLocalDB({this.hyperbook});

  HyperbooksRecord? hyperbook;
  List<ChaptersRecord> chapterList = [];
  List<ReadReferencesRecord> readReferenceList = [];
  List<ConnectedUsersRecord> connectedUserList = [];
  int? workingChapterIndex;
  int? workingReadReferenceIndex;
  int? woorkingConnectedUserIndex;
}

class LocalDB {
  List<HyperbookLocalDB> hyperbooklocalDBList = [];
  int? workingHyperbookIndex;
  bool hyperbooklocalDBValid = false;

  Future<void> loadLocalDB(
      {required DocumentReference? user}) async {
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
          await listReadReferencsList(hyperbook: hh[i].reference, parent: null);
      hyperbooklocalDBList[i].connectedUserList =
          await listConnectedUsersList(parent: hh[i].reference, user: null);

      print('(N71)${hyperbooklocalDBList.length}');
    }
    if(hyperbooklocalDBList.isNotEmpty) {
      workingHyperbookIndex = 0;
      hyperbooklocalDBValid = true;
    }
  }

  HyperbooksRecord workingHyperbook(){
    return hyperbooklocalDBList[workingHyperbookIndex!].hyperbook!;
  }


  dumpLocalDB(){
    print('(LD_workingIndex)${workingHyperbookIndex}');
    print('(LD_length)${hyperbooklocalDBList.length}');
    for(int i = 0; i < hyperbooklocalDBList.length; i++){
      print('(LD_hyperbook)${i},${hyperbooklocalDBList[i].hyperbook!.title}');
      print('(LD_Chapters)${i},${hyperbooklocalDBList[i].chapterList.length}');
      print('(LD_ReadReferences)${i},${hyperbooklocalDBList[i].readReferenceList.length}');
      print('(LD_ConnectedUsers)${i},${hyperbooklocalDBList[i].chapterList.length}');

    }
  }

}
