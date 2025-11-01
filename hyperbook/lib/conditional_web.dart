// import 'dart:html' as html;
import 'dart:html';

import 'package:web/web.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

bool determineIsIncomingResetPassword(){
  String loadingParameter = '';
  bool result = false;
  //>print('(IN0)${window.location}++++${loadingParameter}****${result}');
  if (true/*kIsWeb*/) {
        List<String> locationSplit = window.location.toString().split('?');
        if (locationSplit.length >= 2) {
          loadingParameter = locationSplit[1];
          result = ((loadingParameter != null) && (loadingParameter!.contains('reset')));
        }
        //>print('(IN1)${window.location}++++${loadingParameter}****${result}');
    }
  return result;
}
