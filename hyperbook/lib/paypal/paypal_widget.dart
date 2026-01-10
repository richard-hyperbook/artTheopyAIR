import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// import '/auth/firebase_auth/auth_util.dart';
// import '/backend/backend.dart';
// import '/backend/firebase_storage/storage.dart';
import '../localDB.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/upload_data.dart';
import 'paypal_model.dart';
import 'package:hyperbook/appwrite_interface.dart';
import 'package:appwrite/models.dart' as models;
import 'package:universal_html/html.dart' as html;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;
import 'package:hyperbook/conditional.dart';
export 'paypal_model.dart';
import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';
import 'dart:io';
import 'package:intl/intl.dart';
import 'dart:typed_data';
import 'package:http/http.dart' as http;



String? _accessToken;
DateTime? _tokenExpiry;
const _tokenBufferSeconds = 30;
final bool sandbox = false;
http.Client _http =  http.Client();
// Map<String, dynamic> jsonResp = {};
var jsonResp;

const String clientId = 'AfSp9ZPr_otDp1PWbO8sOnVewxTFGAWVAvJtSzKzv-T1S7aeAPBtR2Xxc4Nu8k59uyOBy11204yJVCKi';
const String secret = 'EM-F2VJjRpE8pvuL7EH91bhtshGmYf0BqRn15qnqUSQQuZFs8tB4MmpwtKzB_f7upzYgmJKTqT3394UP';

class PayPalException implements Exception {
  final int statusCode;
  final dynamic body;
  PayPalException(this.statusCode, this.body);
  @override
  String toString() => 'PayPalException($statusCode): $body';
}


String get _baseUrl =>
    sandbox ? 'https://api.sandbox.paypal.com' : 'https://api.paypal.com';
Future<void> _ensureAccessToken() async {
  if (_accessToken != null &&
      _tokenExpiry != null &&
      DateTime.now().isBefore(
        _tokenExpiry!.subtract(Duration(seconds: _tokenBufferSeconds)),
      ))
    return;
  await _fetchAccessToken();
}

Future<void> _fetchAccessToken() async {
  final uri = Uri.parse('$_baseUrl/v1/oauth2/token');
  final creds = base64.encode(utf8.encode('$clientId:$secret'));
  final resp = await _http.post(
    uri,
    headers: {
      'Authorization': 'Basic $creds',
      'Content-Type': 'application/x-www-form-urlencoded',
    },
    body: 'grant_type=client_credentials',
  );
  print('(PQ1)${resp.statusCode}');
  print(resp.body);

  if (resp.statusCode < 200 || resp.statusCode >= 300) {
    throw PayPalException(resp.statusCode, resp.body);
  }
  //  var checkoutUrl = resp["approvalUrl"];
  //   var x =  _accessToken = jsonResp[["approvalUrl"] as String?;
  jsonResp = json.decode(resp.body);
  _accessToken = jsonResp['access_token'] as String?;
  final int? expiresIn = jsonResp['expires_in'] as int?;
  print('(PQ2)${resp.statusCode}');
  print(resp);
  _tokenExpiry = DateTime.now().add(
    Duration(seconds: (expiresIn ?? 3600)),
  ); // fallback 1 hour if missing
}

Map<String, dynamic> _handleResponse(http.Response resp) {
  final status = resp.statusCode;
  final body = resp.body.isNotEmpty ? json.decode(resp.body) : null;
  print('(PQ5)${status}');
  print(resp);
  if (status >= 200 && status < 300) {
    return body is Map<String, dynamic> ? body : {'data': body};
  } else {
    throw PayPalException(status, body ?? resp.body);
  }
}

Map<String, String> _authHeaders() {
  return {
    'Content-Type': 'application/json',
    if (_accessToken != null) 'Authorization': 'Bearer $_accessToken',
  };
}

class PayPalWidget extends StatefulWidget {
  const PayPalWidget({super.key});

  @override
  _PayPalWidgetState createState() => _PayPalWidgetState();
}

class _PayPalWidgetState extends State<PayPalWidget> {
  late PayPalModel _model;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PayPalModel());

    _model.textController ??=
        TextEditingController(text: currentUserDisplayName);
    WidgetsBinding.instance.addPostFrameCallback((_) => setState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }



  Future<void> getPayPalListOfPlans(
      ) async {
    await _ensureAccessToken();
    print('(PQ3)');
    // https://api-m.sandbox.paypal.com/v1/billing/plans?sort_by=create_time&sort_order=desc
    final uri = Uri.parse('$_baseUrl/v1/billing/plans?sort_by=create_time&sort_order=desc');
    final resp = await _http.get(
      uri,
      headers: _authHeaders(),
      // body: json.encode(orderBody),
    );
    print('(PQ6)${resp.statusCode}');
    print(resp.body);
    jsonResp = json.decode(resp.body);
    print('(PQ7)${jsonResp.keys}');
    print(jsonResp['plans'][0]);
    int noOfPlans = jsonResp['plans'][0]['links'].length as int;
    print('(PQ8)${noOfPlans}');
    var resp2;
    for(int i = 0; i < noOfPlans; i++){
      String linkPlan = jsonResp['plans'][0]['links'][i]['href'] as String;
      print('(PQ9)${i}++++${linkPlan}');
      final uri2 = Uri.parse(linkPlan);
      resp2 = await _http.get(
        uri,
        headers: _authHeaders(),
        // body: json.encode(orderBody),
      );
      print('(PQ10)${resp2.statusCode}');
      print(resp2.body);
      print('(PQ11)${resp2.reasonPhrase}');
      final uri3 = Uri.parse('$_baseUrl/v1/billing/plans?sort_by=create_time&sort_order=desc');
      final resp = await _http.get(
        uri,
        headers: _authHeaders(),
        // body: json.encode(orderBody),
      );

    }
    final uri4 = Uri.parse('$_baseUrl/v1/billing/subscriptions');
    final resp4 = await _http.get(
      uri4,
      headers: _authHeaders(),
      // body: json.encode(orderBody),
    );
    print('(PQ12)${resp4.statusCode}');
    print(resp4.body);
    var jsonResp4 = json.decode(resp4.body);
    int noOfSubs = jsonResp4['subscriptions'].length as int;
    print('(PQ13)${noOfSubs}');
    for(int j = 0; j < noOfSubs; j++){
      var linkInfo =  jsonResp4['subscriptions'][j];
      print('(PQ14)${j}');
      print(linkInfo['status']);
      print('(PQ15)${j}');
      print(linkInfo);
      var linkToSub = (linkInfo['links'][0]['href'] as String);
      print('(PQ16)${linkToSub}');
      final uri5 = Uri.parse(linkToSub);
      final resp5 = await _http.get(
        uri5,
        headers: _authHeaders(),
        // body: json.encode(orderBody),
      );
      print(resp5.body);
      var jsonResp5 = json.decode(resp5.body);
      print('(PQ17)${jsonResp5['custom_id']}');
    }

    // return _handleResponse(resp2);
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();
    print(
        '(PQ30)${currentUser!.chapterColorInts}&&&&${currentUser!.reference!.path}');
    return
      SingleChildScrollView(
        child: Column(
          children: [

            FFButtonWidget(
              onPressed: () async {
                getPayPalListOfPlans();
              },
              text: 'PP Query',
              options: FFButtonOptions(
                width: 130.0,
                height: 50.0,
                padding: const EdgeInsetsDirectional.fromSTEB(
                    0.0, 0.0, 0.0, 0.0),
                iconPadding:
                const EdgeInsetsDirectional.fromSTEB(
                    0.0, 0.0, 0.0, 0.0),
                color:
                FlutterFlowTheme.of(context).primary,
                textStyle: FlutterFlowTheme.of(context)
                    .titleSmall
                    .override(
                  fontFamily: 'Rubik',
                  color: Colors.white,
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
                elevation: 2.0,
                borderSide: const BorderSide(
                  color: Colors.transparent,
                ),
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),


            showPayPalButton(),


          ],
        ),
      );
  }
}
