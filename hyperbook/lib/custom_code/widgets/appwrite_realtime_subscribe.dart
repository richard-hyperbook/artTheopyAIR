// import '../utils/utils.dart';
import 'package:hyperbook/appwrite_interface.dart';
import 'package:appwrite/appwrite.dart' as appwrite;
import 'package:appwrite/appwrite.dart';

Future<void> chapterSubscribe(Function setStateCallback) async {
  final realtime = appwrite.Realtime(client!);
  final String chapterItemPrefix =
      'databases.${databaseRef.path}.collections.${chaptersRef.path}.documents.';
  chapterSubscriptionStringList.clear();
  for (ChaptersRecord c in currentCachedChapterList) {
    chapterSubscriptionStringList.add(chapterItemPrefix + c.reference!.path!);
  }
  print('(SSC1)${chapterSubscriptionStringList}');
  chapterChapterSubscription = await realtime.subscribe(chapterSubscriptionStringList);
  print(
      '(SSC2)${chapterChapterSubscription!.channels}^^^^${chapterChapterSubscription!.toString()}');
  /////////////////////////////////////////////
  chapterChapterSubscription!.stream.listen((data) async {
    print(
        '(SSC3)${data.events.first}****${data.payload.length}????${data.payload.entries}');
    String firstEvent = data.events.first;
    print('(SSC4)${firstEvent}');
    List<String> firstEventList = firstEvent.split('.');
    if (firstEventList[4] != 'documents') {
      print('(ERROR 1)${firstEvent[4]}');
      return;
    }
    String chapterPath = firstEventList[5];
    for (String x in data.payload.keys) {
      print('(SSC5)${x}:${data.payload[x]}');
    }
    String payloadOp = firstEventList.last;
    setCurrentCachedChapterIndex(chapter: DocumentReference(path: chapterPath));
    switch (payloadOp) {
      case 'delete':
        for (int i = 0; i < currentCachedChapterList.length; i++) {
          print('(SSC7)${currentCachedChapterList[i].reference!.path}');
          if (currentCachedChapterList[i].reference!.path ==
              data.payload['\$id']) {
            print('(SSC8)${data.payload['title']}');
            currentCachedChapterList.removeAt(i);
          }
        }
        break;
      case 'update':
        print('(SSC17A)${currentCachedChapterIndex}}');
        print(
            '(SSC17AA)${currentCachedChapterList.length}****${currentCachedChapterIndex}>>>>${data.payload}');
        currentCachedChapterList[currentCachedChapterIndex!] =
            fromDatabaseChapterMap(docMap: data.payload);
        break;
      case 'create':
        print('(SSC50)${data.payload}');
        ChaptersRecord chapter = fromDatabaseChapterMap(docMap: data.payload);
        currentCachedChapterList.add(chapter);
        print(
            '(SSC51)${currentCachedChapterList}++++${currentCachedChapterList.last.title}');
        break;
      default:
        print('(SSC199)${payloadOp}');
    }
    print('(SSC60)${isDrawingMap}');
    // if (!isDrawingMap) {
      setStateCallback();
    // }
  });
}

Future<void>  chapterUnsubscribe() async {
  print('(SSUS2)${chapterChapterSubscription}');
  if(chapterChapterSubscription != null) {
    await chapterChapterSubscription!.close();
    print('(SSUS2A)${chapterChapterSubscription!.channels}');
  }
}

void readReferenceSubscribe(Function setStateCallback, String caller) {
  final realtime = appwrite.Realtime(client!);
  final String readReferenceItemPrefix =
      'databases.${databaseRef.path}.collections.${readReferencesRef.path}.documents.';
  readReferenceSubscriptionStringList.clear();
  for (ReadReferencesRecord c in currentCachedReadReferenceList) {
    readReferenceSubscriptionStringList.add(readReferenceItemPrefix + c.reference!.path!);
  }
  print('(SSR1)${readReferenceSubscriptionStringList}');
  chapterReadReferenceSubscription = realtime.subscribe(readReferenceSubscriptionStringList);
  print(
      '(SSR2)${chapterReadReferenceSubscription!.channels}^^^^${chapterReadReferenceSubscription!.toString()}');
  /////////////////////////////////////////////
  chapterReadReferenceSubscription!.stream.listen((data) async {
    print(
        '(SSR3R)${data.events.first}****${data.payload.length}????${data.payload.entries}');
    String firstEvent = data.events.first;
    print('(SSR4)${firstEvent}');
    List<String> firstEventList = firstEvent.split('.');
    if (firstEventList[4] != 'documents') {
      print('(ERROR 1)${firstEvent[4]}');
      return;
    }
    String readReferencePath = firstEventList[5];
    for (String x in data.payload.keys) {
      print('(SSR5)${x}:${data.payload[x]}');
    }
    String payloadOp = firstEventList.last;
    setCurrentCachedReadReferenceIndex(
        readReference: DocumentReference(path: readReferencePath));
    switch (payloadOp) {
      case 'delete':
        for (int i = 0; i < currentCachedReadReferenceList.length; i++) {
          print('(SSR7)${currentCachedReadReferenceList[i].reference!.path}');
          if (currentCachedReadReferenceList[i].reference!.path ==
              data.payload['\$id']) {
            print('(SSR8)${data.payload['title']}');
            currentCachedReadReferenceList.removeAt(i);
          }
        }
        break;
      case 'update':
        print('(SSR17A)${currentCachedReadReferenceIndex}++++${caller}&&&&${data.payload}');
        print(
            '(SSR17AA)${currentCachedReadReferenceList.length}****${currentCachedReadReferenceList[currentCachedReadReferenceIndex!].readStateIndex}');
        currentCachedReadReferenceList[currentCachedReadReferenceIndex!] =
            fromDatabaseReadReferenceMap(docMap: data.payload);
        break;
      case 'create':
        print('(SSR50)${data.payload}');
        ReadReferencesRecord readReference =
            fromDatabaseReadReferenceMap(docMap: data.payload);
        currentCachedReadReferenceList.add(readReference);
        print(
            '(SSR51)${currentCachedReadReferenceList}++++${currentCachedReadReferenceList.last.reference!.path}');
        break;
      default:
        print('(SSR199)${payloadOp}');
    }
    // if (!isDrawingMap) {
      setStateCallback();
    // }
  });
}

Future<void>  readReferenceUnsubscribe() async {
  print('(SSUS1)${chapterReadReferenceSubscription}');
  if(chapterReadReferenceSubscription != null) {
    await chapterReadReferenceSubscription!.close();
    print('(SSUS1A)${chapterReadReferenceSubscription}');
  }
}

void hyperbookDisplaySubscribe(Function setStateCallBack) {
  final realtime = appwrite.Realtime(client!);

  List<String> subscriptionStringList = [
    'databases.${databaseRef.path}.collections.${hyperbooksRef.path}.documents'
  ];
  // for(CachedHyperbook c in cachedHyperbookList){
  //   subscriptionStringList.add('databases.${databaseRef.path}.collections.${hyperbooksRef.path}.documents.' + c.hyperbook!.reference!.path!);
  // }
  print('(SSS1)${subscriptionStringList}');
  hyperbookDisplaySubscription = realtime.subscribe(subscriptionStringList);
  print(
      '(SSS2)${hyperbooksRef.path}++++${hyperbookDisplaySubscription!.channels}^^^^${hyperbookDisplaySubscription!.toString()}');
  /////////////////////////////////////////////
  hyperbookDisplaySubscription!.stream.listen((data) async {
    print(
        '(SSS3)${data.events.length}****${data.payload.length}????${data.payload.entries}');
    // for (String x in data.events) {
    //   print('(NS4)${x}');
    // }
    String firstEvent = data.events.first;
    print('(SSS4)${firstEvent}');
    for (String x in data.payload.keys) {
      print('(SSS5)${x}:${data.payload[x]}');
    }
    List<String> firstEventList = firstEvent.split('.');
    String payloadOp = firstEventList.last;
    switch (payloadOp) {
      case 'delete':
        for (int i = 0; i < cachedHyperbookList.length; i++) {
          print('(SSS7)${cachedHyperbookList[i].hyperbook!.reference!.path}');
          if (cachedHyperbookList[i].hyperbook!.reference!.path ==
              data.payload['\$id']) {
            print('(SSS8)${data.payload['title']}');
            cachedHyperbookList.removeAt(i);
          }
        }
        break;
      case 'update':
        for (var c in cachedHyperbookList) {
          print('(SSS7A)${c.hyperbook!.reference!.path}');
          if (c.hyperbook!.reference!.path == data.payload['\$id']) {
            print('(SSS18)${data.payload['title']}');
            c.hyperbook = fromDatabaseHyperbookMap(docMap: data.payload);
          }
        }
        break;
      case 'create':
        print('(SSS50)${data.payload}');
        HyperbooksRecord hyperbook =
            fromDatabaseHyperbookMap(docMap: data.payload);
        CachedHyperbook cachedH = CachedHyperbook(hyperbook,/* null,*/ [], []);
        cachedHyperbookList.add(cachedH);
        print(
            '(SSS51)${cachedHyperbookList}++++${cachedHyperbookList.last.hyperbook!.title}');
        break;
      default:
        print('(SS199A)${payloadOp}');
    }
    if (setStateCallBack != null) {
      setStateCallBack!();
    }
  });
}

Future<void>  hyperbookDisplayUnsubscribe() async {
  print('(SSX1)${hyperbookDisplaySubscription }');
  if(hyperbookDisplaySubscription != null) {
    await hyperbookDisplaySubscription!.close();
  }
}

void hyperbookEditSubscribe(Function setStateCallBack) {
final realtime = appwrite.Realtime(client!);

print('(SSNCW1)${currentCachedHyperbookIndex}');
  CachedHyperbook c = cachedHyperbookList[currentCachedHyperbookIndex!];
  List<String>
      subscriptionStringList = [];
    /*  [
    'databases.${databaseRef.path}.collections.${hyperbooksRef.path}.documents.' +
        c.hyperbook!.reference!.path!
  ];*/
  for (ConnectedUsersRecord cu in c.connectedUserList) {
    subscriptionStringList.add(
        'databases.${databaseRef.path}.collections.${connectedUsersRef.path}.documents.' +
            cu.reference!.path!);
  }

  print('(SSSE1)${subscriptionStringList}');
  hyperbookEditSubscription = realtime.subscribe(subscriptionStringList);
  //print(
  //   '(NSE2)${hyperbooksRef.path}++++${hyperbookSubscription!.channels}^^^^${hyperbookSubscription!.toString()}');
/////////////////////////////////////////////
hyperbookEditSubscription!.stream.listen((data) async {
    print(
        '(SSSE3)${data.events.length}****${data.payload.length}????${data.payload.entries}');
    // for (String x in data.events) {
    //   print('(NS4)${x}');
    // }
    String firstEvent = data.events.first;
    print('(SSSE4)${firstEvent}');
    for (String x in data.payload.keys) {
      print('(SSS5)${x}:${data.payload[x]}');
    }
    List<String> firstEventList = firstEvent.split('.');
    String payloadOp = firstEventList.last;
    switch (payloadOp) {
      case 'delete':
        for (int i = 0; i < cachedHyperbookList.length; i++) {
          print('(SSSE7)${cachedHyperbookList[i].hyperbook!.reference!.path}');
          if (cachedHyperbookList[i].connectedUserList != null) {
            for (int j = 0;
                j < cachedHyperbookList[i].connectedUserList.length;
                j++) {
              if (cachedHyperbookList[i].connectedUserList[j].reference!.path ==
                  data.payload['\$id']) {
                print('(SSSE8)${data.payload['displayName']}');
                cachedHyperbookList[i].connectedUserList.removeAt(j);
                break;
              }
            }
          }
        }
        break;
      case 'update':
        for (int i = 0; i < cachedHyperbookList.length; i++) {
          print('(SSSE7A)${cachedHyperbookList[i].hyperbook!.reference!.path}');
          if (cachedHyperbookList[i].connectedUserList != null) {
            for (int j = 0;
                j < cachedHyperbookList[i].connectedUserList.length;
                j++) {
              if (cachedHyperbookList[i].connectedUserList[j].reference!.path ==
                  data.payload['\$id']) {
                print('(SSSE8A)${data.payload['displayName']}');
                cachedHyperbookList[i].connectedUserList[j] =
                    fromDatabaseConnectedUserMap(docMap: data.payload);
                break;
              }
            }
          }
        }
        break;

      case 'create':
        print('(SSSE50)${data.payload}');
        for (int i = 0; i < cachedHyperbookList.length; i++) {
          if(data.payload['parent'] == cachedHyperbookList[i].hyperbook!.reference!.path){
            ConnectedUsersRecord newConnectedUser = fromDatabaseConnectedUserMap(docMap: data.payload);
            cachedHyperbookList[i].connectedUserList.add(newConnectedUser);
            break;
          }
        }
        break;
      default:
        print('(SS19C)${payloadOp}');
    }
    print('(SSSE21)${setStateCallBack}');
    if (setStateCallBack != null) {
      setStateCallBack!();
    }
  });
}

Future<void>  hyperbookEditUnsubscribe() async {
  print('(SSX2)${hyperbookDisplaySubscription }');
  if(hyperbookEditSubscription != null) {
    await hyperbookEditSubscription!.close();
  }
}
