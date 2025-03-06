# hyperbook

TODO
* remember last login
* sort out moderator pull down on Hyperbooks page (show blank if all moderators)
* Choosing a moderator should make the page refresh
* Store map coords in CONNECTED USERS tables but allow moderators to set default values in CHAPTERS
    * allow readers to reset their coords to moderator's values
* Make sure all pages work on different screen sizes
* Submit to Play and Apple stores
* Sort out editor - buttons missing at bottom of page 
* Investigate monetization
* Sort out visibility and permissions
* add tooltips to Chapter Read, Hyperbook Display, etc.
* New database fields:
*   createdDateTime, modifiedDateTime on chapters

ENHANCEMENTS

* <1> Allow users to add comments by creating new chapters & allow create new chapter
  when adding link in editor
* <5> Add return button in chapter read when arrive from other chapter (implies push
  and pop)
* Add like/dislike facility with publicly visible results
* Decide whether shapes and sizes of nodes should carry meaning
* Add notification system on hyperbook changes
* Add facility in Chapter Edit to insert standard icons in chapters
* Standardize icons
* Remove ConnectedUser collection
* Improve introduction

CONNECTEDUSER STATUS: Moderator, Reader, Writer (modify only own chapters, add chapters as comments),
Editor (modify all chapters)


1. Discussion Group: 
2. Collaborative Document: 
3. Open Forum: 
4. Open Document: 
5. Commentable Document: 
6. Available Document: 
7. Closed Document: 

   1, 'Discussion Group', Moderator invites writers who can create, edit and delete own
   chapters, add link to new chapter as comment. Hyperbook hidden.
   2, 'Collaborative Document', Moderator invites readers collorators and editors who can create 
      chapters. Hyperbook hidden.
   3, 'Open forum', Writers can request to be admitted; they can then create, edit and delete own
   chapters, add link to new chapter as comment.  Open to all readers. Hyperbook on public list.
   4, 'Open for Comments', Open to all readers, only moderator creates content.  Hyperbook on public list.
   5, 'Frozen Document', Readers can request to gain access. Hyperbook on public list.
   6, 'Closed Document', Moderator invites readers. Hyperbook hidden.

Options for Documents:
1. Role of all unconnected
2. 
3. 

When account created:
1. UsersRecord created
2. ReadReferencesRecord for Hyperbook Tutorial created
3. Set currentUser, set currentReadReferences
When user logs on:
1. Set currentUser, set currentReadReferences 
When hyperbook created:
1. HyperbooksRecord created with currentUser as Moderator, type field set
2. 'Indroduction' chapter created and set in HyperbooksRecord startChapter field with top left xCoords and yCoords
3. ConnectedUsersRecord created with blank requesting field and status field set to 'Author'
4. ReadReferencesRecord created on currentUser for 'Introduction' chapter with all can.. fields set to true
    and role set to 'Author'
When a user is given a role for a Hyperbook:
1. ConnectedUsersRecord created, display_name, user fields set; status field set with role
When a user tries to read a chapter:
1. If a ReadReferencesRecord exists, use it
2. If a ReadReferencesRecord does not exist, create one using the status field in the connectedUsersRecord
   for the currentUser
3. The canRead field determines access
When a user tries to write a chapter:
1. If a ReadReferencesRecord exists, use it
2. If a ReadReferencesRecord does not exist, create one using the status field in the connectedUsersRecord
   for the currentUser
3. The canWrite field determines access if the ConnectedUsersRecord status is 'Editor', 'Author' or
     'Moderator'
When a user tries to comment on a chapter:
1. If a ReadReferencesRecord exists, use it
2. If a ReadReferencesRecord does not exist, create one using the status field in the connectedUsersRecord
     for the currentUser
3. The canComment field determines access, if OK then add a comment HTML at the end of the chapter
     and create a new chapter and a ReadReferencesRecord on currentUser 
When a user tries to link to a new chapter:
1. If a ReadReferencesRecord exists, use it
2. If a ReadReferencesRecord does not exist, create one using the status field in the connectedUsersRecord
     for the currentUser
3. The canLink field determines access, if OK then add a link HTML in cursor position in chapter
     and create a new chapter and a ReadReferencesRecord on currentUser; xCoord and yCoord copied 
     from ChaptersRecord
When a hyperbook is chosen:
1. Set currentHyperbook, currentConnectedUser, currentChapters
When a chapter is chosen:
1. Set currentChapter
Hyperbook is visible when OR:
1. currentUser is moderator
2. Hyperbook type allows general visibility
3. currentUser has a ConnectedUsersRecord in hyperbook
Chapter is visible (i.e appears with read icon) when OR:
1. currentUser is moderator or author
2. Hyperbook type allows general visibility
3. currentUser has a ConnectedUsersRecord in hyperbook
4. If user has a ReadReferencesRecord where canRead is false then not visible
Chapter can be written (ie. edit icon appears) OR:
1. currentUser is moderator or author
2. If no ReadReferencesRecord then create one with can.. fields set from currentConnectedUser
3. If user has a ReadReferencesRecord where canWrite is true or canLink is true
User can request access to Hyperbook (i.e. read access icon appears) AND:
1. If not author or moderator
2. Hyperbook type allows users to request access generally OR (to those with connectedUsersRecords)
User can access hyperbook detail (ie. hyperbook edit icon appears)
1. User is Moderator
    
//TODO Add facility to add icons
//TODO Remove rendflex from Nav Bar
//TODO tidy up caching


// File generated by FlutterFire CLI.
// ignore_for_file: type=lint
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
class DefaultFirebaseOptions {
static FirebaseOptions get currentPlatform {
if (kIsWeb) {
return web;
}
switch (defaultTargetPlatform) {
case TargetPlatform.android:
return android;
case TargetPlatform.iOS:
return ios;
case TargetPlatform.macOS:
return macos;
case TargetPlatform.windows:
return windows;
case TargetPlatform.linux:
throw UnsupportedError(
'DefaultFirebaseOptions have not been configured for linux - '
'you can reconfigure this by running the FlutterFire CLI again.',
);
default:
throw UnsupportedError(
'DefaultFirebaseOptions are not supported for this platform.',
);
}
}

static const FirebaseOptions web = FirebaseOptions(
apiKey: 'AIzaSyCR5_zkGNYVi_G5PR0g-KaCaBdBkg2Ck7c',
appId: '1:759857387012:web:f06eb36c780eac18bcc751',
messagingSenderId: '759857387012',
projectId: 'hyperbook-52ff7',
authDomain: 'hyperbook-52ff7.firebaseapp.com',
storageBucket: 'hyperbook-52ff7.appspot.com',
measurementId: 'G-T67R96MPW6',
);

static const FirebaseOptions android = FirebaseOptions(
apiKey: 'AIzaSyDO52RsQjEJeXSX8se2DU6oPNPKEXp0-yw',
appId: '1:759857387012:android:d30e939d3992844ebcc751',
messagingSenderId: '759857387012',
projectId: 'hyperbook-52ff7',
storageBucket: 'hyperbook-52ff7.appspot.com',
);

static const FirebaseOptions ios = FirebaseOptions(
apiKey: 'AIzaSyDVv317uwluc1kaDUdXN9MVJcBQh0bUVcU',
appId: '1:759857387012:ios:6bfa7fb68fb4ede0bcc751',
messagingSenderId: '759857387012',
projectId: 'hyperbook-52ff7',
storageBucket: 'hyperbook-52ff7.appspot.com',
androidClientId: '759857387012-k2spof8321mrkeal2h3sb1kcfqn6pqbr.apps.googleusercontent.com',
iosClientId: '759857387012-f79ujkcarralh5bp8ca6g9ib4nfoqam2.apps.googleusercontent.com',
iosBundleId: 'uk.org.lifegroup.hyperbook',
);

static const FirebaseOptions macos = FirebaseOptions(
apiKey: 'AIzaSyDVv317uwluc1kaDUdXN9MVJcBQh0bUVcU',
appId: '1:759857387012:ios:6bfa7fb68fb4ede0bcc751',
messagingSenderId: '759857387012',
projectId: 'hyperbook-52ff7',
storageBucket: 'hyperbook-52ff7.appspot.com',
androidClientId: '759857387012-k2spof8321mrkeal2h3sb1kcfqn6pqbr.apps.googleusercontent.com',
iosClientId: '759857387012-f79ujkcarralh5bp8ca6g9ib4nfoqam2.apps.googleusercontent.com',
iosBundleId: 'uk.org.lifegroup.hyperbook',
);

static const FirebaseOptions windows = FirebaseOptions(
apiKey: 'AIzaSyBHSsPNYbKq5wyERTBZsBxee7eoe060KPI',
appId: '1:759857387012:web:c79d158115dc2eb1bcc751',
messagingSenderId: '759857387012',
projectId: 'hyperbook-52ff7',
authDomain: 'hyperbook-52ff7.firebaseapp.com',
storageBucket: 'hyperbook-52ff7.appspot.com',
measurementId: 'G-YPS4F61FPY',
);
}
