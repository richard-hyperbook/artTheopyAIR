import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

import '../../flutter_flow/flutter_flow_util.dart';
import '../backend.dart';
import 'serialization_util.dart';

final Set<String?> _handledMessageIds = <String?>{};

class PushNotificationsHandler extends StatefulWidget {
  const PushNotificationsHandler({super.key, required this.child});

  final Widget child;

  @override
  _PushNotificationsHandlerState createState() =>
      _PushNotificationsHandlerState();
}

class _PushNotificationsHandlerState extends State<PushNotificationsHandler> {
  bool _loading = false;

  Future handleOpenedPushNotification() async {
    if (isWeb) {
      return;
    }

    final RemoteMessage? notification = await FirebaseMessaging.instance.getInitialMessage();
    if (notification != null) {
      await _handlePushNotification(notification);
    }
    FirebaseMessaging.onMessageOpenedApp.listen(_handlePushNotification);
  }

  Future _handlePushNotification(RemoteMessage message) async {
    if (_handledMessageIds.contains(message.messageId)) {
      return;
    }
    _handledMessageIds.add(message.messageId);

    if (mounted) {
      setState(() => _loading = true);
    }
    try {
      final String initialPageName = message.data['initialPageName'] as String;
      final Map<String, dynamic> initialParameterData = getInitialParameterData(message.data);
      final Future<ParameterData> Function(Map<String, dynamic> p1)? parametersBuilder = parametersBuilderMap[initialPageName];
      if (parametersBuilder != null) {
        final ParameterData parameterData = await parametersBuilder(initialParameterData);
        context.pushNamed(
          initialPageName,
          pathParameters: parameterData.pathParameters,
          extra: parameterData.extra,
        );
      }
    } catch (e) {
      //%print('Error: $e');
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  void initState() {
    super.initState();
    handleOpenedPushNotification();
  }

  @override
  Widget build(BuildContext context) => _loading
      ? Container(
          color: Colors.transparent,
          child: Image.asset(
            'assets/images/hyperbook1.png',
            fit: BoxFit.fitWidth,
          ),
        )
      : widget.child;
}

class ParameterData {
  const ParameterData(
      {this.requiredParams = const <String, String?>{}, this.allParams = const {}});
  final Map<String, String?> requiredParams;
  final Map<String, dynamic> allParams;

  Map<String, String> get pathParameters => Map.fromEntries(
        requiredParams.entries
            .where((MapEntry<String, String?> e) => e.value != null)
            .map((MapEntry<String, String?> e) => MapEntry(e.key, e.value!)),
      );
  Map<String, dynamic> get extra => Map.fromEntries(
        allParams.entries.where((MapEntry<String, dynamic> e) => e.value != null),
      );

  static Future<ParameterData> Function(Map<String, dynamic>) none() =>
      (Map<String, dynamic> data) async => const ParameterData();
}

final Map<String, Future<ParameterData> Function(Map<String, dynamic> p1)> parametersBuilderMap =
    <String, Future<ParameterData> Function(Map<String, dynamic>)>{
  'createAccount': ParameterData.none(),
  'login': ParameterData.none(),
  'editProfile': ParameterData.none(),
  'profilePage': ParameterData.none(),
  'changePassword': ParameterData.none(),
  'registerPage': ParameterData.none(),
  'phoneSignIn': ParameterData.none(),
  'verifyPhone': ParameterData.none(),
  'chapterEdit': (Map<String, dynamic> data) async => ParameterData(
        allParams: {
          'chapter': getParameter<DocumentReference>(data as Map<String, DocumentReference<Object?>>, 'chapter'),
          'title': getParameter<String>(data as Map<String, String>, 'title'),
          'body': getParameter<String>(data as Map<String, String>, 'body'),
          'hyperbook': getParameter<DocumentReference>(data, 'hyperbook'),
          'user': getParameter<DocumentReference>(data, 'user'),
        },
      ),
  'settings': ParameterData.none(),
  'map_display': (Map<String, dynamic> data) async => ParameterData(
        allParams: {
          'hyperbook': getParameter<DocumentReference>(data as Map<String, DocumentReference<Object?>>, 'hyperbook'),
          'hyperbookTitle': getParameter<String>(data as Map<String, String>, 'hyperbookTitle'),
          'moderator': getParameter<DocumentReference>(data, 'moderator'),
        },
      ),
  'hyperbook_edit': (Map<String, dynamic> data) async => ParameterData(
        allParams: {
          'hyperbook': getParameter<DocumentReference>(data as Map<String, DocumentReference<Object?>>, 'hyperbook'),
          'hyperbookTitle': getParameter<String>(data as Map<String, String>, 'hyperbookTitle'),
          'hyperbookBlurb': getParameter<String>(data as Map<String, String>, 'hyperbookBlurb'),
          'hyperbookType': getParameter<int>(data as Map<String, int>, 'hyperbookType'),
          'requresReaderApproval':
              getParameter<String>(data as Map<String, String>, 'requresReaderApproval'),
          'requiresWriterApproval':
              getParameter<String>(data as Map<String, String>, 'requiresWriterApproval'),
          'nonMemberRole': getParameter<String>(data as Map<String, String>, 'nonMemberRole'),
          'startChapter': getParameter<DocumentReference>(data, 'startChapter'),
          'collaboratorPriviledges':
              getParameter<String>(data as Map<String, String>, 'collaboratorPriviledges'),
          'moderator': getParameter<DocumentReference>(data, 'moderator'),
        },
      ),
  'tutorial': ParameterData.none(),
  'chapterRead': (Map<String, dynamic> data) async => ParameterData(
        allParams: {
          'chapter': getParameter<DocumentReference>(data as Map<String, DocumentReference<Object?>>, 'chapter'),
          'title': getParameter<String>(data as Map<String, String>, 'title'),
          'body': getParameter<String>(data as Map<String, String>, 'body'),
          'hyperbookTitle': getParameter<String>(data as Map<String, String>, 'hyperbookTitle'),
          'hyperbook': getParameter<DocumentReference>(data, 'hyperbook'),
          'chapterState': getParameter<int>(data as Map<String, int>, 'chapterState'),
          'chapterReaderIndex': getParameter<int>(data as Map<String, int>, 'chapterReaderIndex'),
          'readReference':
              getParameter<DocumentReference>(data, 'readReference'),
        },
      ),
  'chapter_display': (Map<String, dynamic> data) async => ParameterData(
        allParams: {
          'hyperbook': getParameter<DocumentReference>(data as Map<String, DocumentReference<Object?>>, 'hyperbook'),
          'hyperbookTitle': getParameter<String>(data as Map<String, String>, 'hyperbookTitle'),
        },
      ),
  'introduction': ParameterData.none(),
  'backup_hyperbook': (Map<String, dynamic> data) async => ParameterData(
        allParams: {
          'hyperbook': getParameter<DocumentReference>(data as Map<String, DocumentReference<Object?>>, 'hyperbook'),
          'hyperbookTitle': getParameter<String>(data as Map<String, String>, 'hyperbookTitle'),
        },
      ),
  'hyperbook_display': ParameterData.none(),
};

Map<String, dynamic> getInitialParameterData(Map<String, dynamic> data) {
  try {
    final parameterDataStr = data['parameterData'];
    if (parameterDataStr == null ||
        parameterDataStr is! String ||
        parameterDataStr.isEmpty) {
      return {};
    }
    return jsonDecode(parameterDataStr) as Map<String, dynamic>;
  } catch (e) {
    //%print('Error parsing parameter data: $e');
    return {};
  }
}
