
import 'package:html_editor_enhanced/utils/utils.dart';
import 'package:hyperbook/appwrite_interface.dart';
import 'package:appwrite/appwrite.dart' as appwrite;
import 'package:appwrite/appwrite.dart';



void chapterSubscribe(Function setStaeCallback) {
  final realtime = appwrite.Realtime(client!);
  final String chapterItemPrefix = 'databases.${databaseRef.path}.collections.${chaptersRef.path}.documents.';
  List<String> subscriptionStringList = [];
  for (ChaptersRecord c in currentCachedChapterList){
    subscriptionStringList.add(chapterItemPrefix + c.reference!.path!);
  }
  print('(NC1)${subscriptionStringList}');
  chapterChapterSubscription = realtime.subscribe(subscriptionStringList);
  print(
      '(NC2)${chapterChapterSubscription!.channels}^^^^${chapterChapterSubscription!.toString()}');
  /////////////////////////////////////////////
  chapterChapterSubscription!.stream.listen((data) async {
    print('(NC3)${data.events.first}****${data.payload.length}????${data.payload.entries}');
    String firstEvent = data.events.first;
    print('(NC4)${firstEvent}');
    List<String> firstEventList = firstEvent.split('.');
    if(firstEventList[4] != 'documents'){
      print('(ERROR 1)${firstEvent[4]}');
      return;
    }
    String chapterPath = firstEventList[5];
    for (String x in data.payload.keys) {
      print('(NC5)${x}:${data.payload[x]}');
    }
    String payloadOp = firstEventList.last;
    setCurrentCachedChapterIndex(chapter: DocumentReference(path: chapterPath));
    switch(payloadOp){
      case 'delete':
        for (int i = 0; i < currentCachedChapterList.length; i++) {
          print('(NC7)${currentCachedChapterList[i].reference!.path}');
          if (currentCachedChapterList[i].reference!.path == data.payload['\$id']) {
            print('(NC8)${data.payload['title']}');
            currentCachedChapterList.removeAt(i);
          }
        }
        break;
      case 'update':
        print('(NC17A)${currentCachedChapterIndex}}');
        print('(NC17AA)${currentCachedChapterList.length}****${currentCachedChapterList[currentCachedChapterIndex!]}');
        currentCachedChapterList[currentCachedChapterIndex!] = fromDatabaseChapterMap(docMap: data.payload);
        break;
      case 'create':
        print('(NC50)${data.payload}');
        ChaptersRecord chapter = fromDatabaseChapterMap(docMap: data.payload);
        currentCachedChapterList.add(chapter);
        print('(NC51)${currentCachedChapterList}++++${currentCachedChapterList.last.title}');
        break;
      default:
        print('(N199)${payloadOp}');
    }
  setStaeCallback();
  });
}

void readReferenceSubscribe(Function setStateCallback) {
  final realtime = appwrite.Realtime(client!);
  final String readReferenceItemPrefix = 'databases.${databaseRef.path}.collections.${readReferencesRef.path}.documents.';
  List<String> subscriptionStringList = [];
  for (ReadReferencesRecord c in currentCachedReadReferenceList){
    subscriptionStringList.add(readReferenceItemPrefix + c.reference!.path!);
  }
  print('(NCR1)${subscriptionStringList}');
  chapterReadReferenceSubscription = realtime.subscribe(subscriptionStringList);
  print(
      '(NCR2)${chapterReadReferenceSubscription!.channels}^^^^${chapterReadReferenceSubscription!.toString()}');
  /////////////////////////////////////////////
  chapterReadReferenceSubscription!.stream.listen((data) async {
    print('(NCR3)${data.events.first}****${data.payload.length}????${data.payload.entries}');
    String firstEvent = data.events.first;
    print('(NCR4)${firstEvent}');
    List<String> firstEventList = firstEvent.split('.');
    if(firstEventList[4] != 'documents'){
      print('(ERROR 1)${firstEvent[4]}');
      return;
    }
    String readReferencePath = firstEventList[5];
    for (String x in data.payload.keys) {
      print('(NCR5)${x}:${data.payload[x]}');
    }
    String payloadOp = firstEventList.last;
    setCurrentCachedReadReferenceIndex(readReference: DocumentReference(path: readReferencePath));
    switch(payloadOp){
      case 'delete':
        for (int i = 0; i < currentCachedReadReferenceList.length; i++) {
          print('(NCR7)${currentCachedReadReferenceList[i].reference!.path}');
          if (currentCachedReadReferenceList[i].reference!.path == data.payload['\$id']) {
            print('(NCR8)${data.payload['title']}');
            currentCachedReadReferenceList.removeAt(i);
          }
        }
        break;
      case 'update':
        print('(NCR17A)${currentCachedReadReferenceIndex}');
        print('(NCR17AA)${currentCachedReadReferenceList.length}****${currentCachedReadReferenceList[currentCachedReadReferenceIndex!]}');
        currentCachedReadReferenceList[currentCachedReadReferenceIndex!] = fromDatabaseReadReferenceMap(docMap: data.payload);
        break;
      case 'create':
        print('(NCR50)${data.payload}');
        ReadReferencesRecord readReference = fromDatabaseReadReferenceMap(docMap: data.payload);
        currentCachedReadReferenceList.add(readReference);
        print('(NCR51)${currentCachedReadReferenceList}++++${currentCachedReadReferenceList.last.reference!.path}');
        break;
      default:
        print('(NCR199)${payloadOp}');
    }
    setStateCallback();
  });
}
