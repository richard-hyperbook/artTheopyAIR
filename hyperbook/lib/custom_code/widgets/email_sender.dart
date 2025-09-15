import 'package:http/http.dart';
import 'dart:convert';

enum EmailType { inviteUser, roleRequest, roleGrant }

Future<void> sendemail(
    {required EmailType emailType,
    required String userDisplayName,
    required String userEmail,
    required String hyperbookName,
    required String inviteeEmail,
    String inviteeDisplayName = '',
    String newRole = 'Unknown'}) async {
  /* final bodyJson = '''{
      "sender":{
      "name": "${userDisplayName}",
      "email":"${userEmail}"
      },
      "to":[
      {
      "email":"${inviteeEmail}",
      "name":"fred"
      }
      ],
      "subject":"Invitation to access my Hyperbook",
      "htmlContent":
      }
      ''';
*/
  final bodyJsonInviteUser = '''{ 
      "sender":{
      "name": "${userDisplayName}",
      "email":"${userEmail}"
      },
      "to":[
      {
      "email":"${inviteeEmail}",
      "name":"_"
      }
      ],
      "subject":"Invitation to access my Hyperbook",
      "htmlContent":"<html><head></head><body><p>Hello,</p> This is an invitation to join my Hyperbook community. Click on this link: <a href='hyperbook.org'>hyperbook</a>. Enter your email address (${inviteeEmail} and a password, click on <b>Login</b>. Click on <b>Tutorial</b> at the bottom of the sceen and follow the instructions. When you are ready, click on <b>Hyperbooks</b> and you will see a list including my hyperbook ${hyperbookName}.</p><br>${userDisplayName}</body></html>"
      }
      ''';
  final bodyJsonRoleRequest = '''{ 
      "sender":{
      "name": "${userDisplayName}",
      "email":"${userEmail}"
      },
      "to":[
      {
      "email":"${inviteeEmail}",
      "name":"${inviteeDisplayName}"
      }
      ],
      "subject":"Request for a change of role in hyperbook ${hyperbookName}",
      "htmlContent":"<html><head></head><body><p>Hello,</p> ${userDisplayName} (${userEmail}) has requested that their role in hyperbook <b><i>${hyperbookName}</i></b> be changed to <b><i>${newRole}</i></b>.  Open the Hyperbook App, login and find <b><i>${hyperbookName}</i></b> in the list of hyperbooks.  Click on the settings icon and find this request. Click on that and decide whether to grant the request.</body></html>"
      }
      ''';
  final bodyJsonRoleGrant = '''{ 
      "sender":{
      "name": "${userDisplayName}",
      "email":"${userEmail}"
      },
      "to":[
      {
      "email":"${inviteeEmail}",
      "name":"${inviteeDisplayName}"
      }
      ],
      "subject":"Your request for new role in hyperbook ${hyperbookName} has been granted",
      "htmlContent":"<html><head></head><body><p>Hello ${inviteeDisplayName},</p> ${userDisplayName} (${userEmail}) has responded to your request for a change of role in hyperbook ${hyperbookName} to ${newRole}.  Open the Hyperbook App, login and find ${hyperbookName} in the list of hyperbooks.  You will find that you now can access ${hyperbookName} according to your new Role.</body></html>"
      }
      ''';
  String bodyJson = '';
  switch (emailType) {
    case EmailType.inviteUser:
      bodyJson = bodyJsonInviteUser;
      break;
    case EmailType.roleRequest:
      bodyJson = bodyJsonRoleRequest;
      break;
    case EmailType.roleGrant:
      bodyJson = bodyJsonRoleGrant;
      break;
  }

  //"<html><head></head><body>XXX/body></html>"
  print('(SE1)${userEmail}****${inviteeEmail}');

  Response response = await post(
    Uri.parse('https://api.brevo.com/v3/smtp/email'),
    headers: <String, String>{
      'accept': 'application/json',
      'api-key':
          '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',
      'content-type': 'application/json;' 'charset=UTF-8',
    },
    //body: jsonEncode(<String, String>{'title': title}),
    body: bodyJson,
  );
  print(
      '(SE2)${response.body}****${response.statusCode}&&&&${response.request}');
}
