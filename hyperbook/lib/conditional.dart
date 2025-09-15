import 'main.dart';
import 'appwrite_interface.dart';
import 'conditional_stub.dart'
    if (dart.library.io) 'conditional_io.dart'
    if (dart.library.html) 'conditional_web.dart';

    void setIsIncomingResetPassword(){
    isIncomingResetPassword = determineIsIncomingResetPassword();
}


