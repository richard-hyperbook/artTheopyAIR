// Automatic FlutterFlow imports
import 'package:flutter/material.dart';

import '/flutter_flow/flutter_flow_util.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future setupUserOnLogin(BuildContext context, List<int>? userColorsInts) async {
  FFAppState().chosenColors.clear();
  //>print('(NCC1)${userColorsInts}');
  for (int i = 0; i < userColorsInts!.length; i++) {
    FFAppState().chosenColors.add(Color(userColorsInts[i]));
  }
}
