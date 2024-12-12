import 'dart:typed_data';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:mime_type/mime_type.dart';

Future<String?> uploadData(String path, Uint8List data) async {
  final Reference storageRef = FirebaseStorage.instance.ref().child(path);
  final SettableMetadata metadata = SettableMetadata(contentType: mime(path));
  final TaskSnapshot result = await storageRef.putData(data, metadata);
  return result.state == TaskState.success ? result.ref.getDownloadURL() : null;
}
