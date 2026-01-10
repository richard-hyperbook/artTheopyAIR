
import 'package:web/web.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:ui_web' as ui;
import 'dart:html';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';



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
/*
String payPalButtonsHtml = '''
<div id="paypal-button-container-P-9XD161348C181024HNFJ2WZY"></div>
<script src="https://www.paypal.com/sdk/js?client-id=AfSp9ZPr_otDp1PWbO8sOnVewxTFGAWVAvJtSzKzv-T1S7aeAPBtR2Xxc4Nu8k59uyOBy11204yJVCKi-Ed&vault=true&intent=subscription" data-sdk-integration-source="button-factory"></script>
<script>
  paypal.Buttons({
      style: {
          shape: 'rect',
          color: 'gold',
          layout: 'vertical',
          label: 'subscribe'
      },
      createSubscription: function(data, actions) {
        return actions.subscription.create({
          /* Creates the subscription */
          plan_id: 'P-2AU71505MW966013TNFOL2JQ',
        });
      },
      onApprove: function(data, actions) {
        alert(data.subscriptionID); // You can add optional success message for the subscriber here
        console.log('(CS1)');
      }
  }).render('#paypal-button-container-P-9XD161348C181024HNFJ2WZY'); // Renders the PayPal button
</script>
''';
*/

String payPalButtonsHtml2 = '''
<div id="paypal-button-container-P-8PU421947Y7844259NFPDF2Y"></div>
<script src="https://www.paypal.com/sdk/js?client-id=AfSp9ZPr_otDp1PWbO8sOnVewxTFGAWVAvJtSzKzv-T1S7aeAPBtR2Xxc4Nu8k59uyOBy11204yJVCKi&vault=true&intent=subscription" data-sdk-integration-source="button-factory"></script>
<script>
paypal.Buttons({
style: {
shape: 'rect',
color: 'gold',
layout: 'vertical',
label: 'subscribe'
},
createSubscription: function(data, actions) {
return actions.subscription.create({
/* Creates the subscription */
plan_id: 'P-8PU421947Y7844259NFPDF2Y',
custom_id: 'richard.dennis.spencer@gmail.com'
});
},
onApprove: function(data, actions) {
window.parent.postMessage(data.subscriptionID);
alert(data.subscriptionID); // You can add optional success message for the subscriber here
}
}).render('#paypal-button-container-P-8PU421947Y7844259NFPDF2Y'); // Renders the PayPal button
</script>
''';

/*
 plan_id: 'P-9XD161348C181024HNFJ2WZY',
  subscriber: {email_address: 'richard.dennis.spencer@gmail.com'}
var fetch = require('node-fetch');

fetch('https://api-m.sandbox.paypal.com/v1/billing/subscriptions', {
method: 'POST',
headers: {
'Authorization': 'Bearer A21AAGHr9qtiRRXH4oYcQokQgV99rGqEIfgrr8xHCclP0OzmD9KVgg5ppIIg1jzJgQkV4wd02svIvBJyg6cLFJjFow_SjBhxQ',
'Content-Type': 'application/json',
'Accept': 'application/json',
'PayPal-Request-Id': 'SUBSCRIPTION-21092019-001',
'Prefer': 'return=representation'
},
body: JSON.stringify({ "plan_id": "P-5ML4271244454362WXNWU5NQ", "start_time": "2018-11-01T00:00:00Z", "quantity": "20", "shipping_amount": { "currency_code": "USD", "value": "10.00" }, "subscriber": { "name": { "given_name": "John", "surname": "Doe" }, "email_address": "customer@example.com", "shipping_address": { "name": { "full_name": "John Doe" }, "address": { "address_line_1": "2211 N First Street", "address_line_2": "Building 17", "admin_area_2": "San Jose", "admin_area_1": "CA", "postal_code": "95131", "country_code": "US" } } }, "application_context": { "brand_name": "walmart", "locale": "en-US", "shipping_preference": "SET_PROVIDED_ADDRESS", "user_action": "SUBSCRIBE_NOW", "payment_method": { "payer_selected": "PAYPAL", "payee_preferred": "IMMEDIATE_PAYMENT_REQUIRED" }, "return_url": "https://example.com/returnUrl", "cancel_url": "https://example.com/cancelUrl" } })
});
*/

String payPalButtonsHtml3 = '''
<div id="paypal-button-container-P-8PU421947Y7844259NFPDF2Y"></div>
<script src="https://www.paypal.com/sdk/js?client-id=AfSp9ZPr_otDp1PWbO8sOnVewxTFGAWVAvJtSzKzv-T1S7aeAPBtR2Xxc4Nu8k59uyOBy11204yJVCKi&vault=true&intent=subscription" data-sdk-integration-source="button-factory"></script>
<script>
paypal.Buttons({
style: {
shape: 'rect',
color: 'gold',
layout: 'vertical',
label: 'subscribe'
},
createSubscription: function(data, actions) {
return actions.subscription.create({
/* Creates the subscription */
plan_id: 'P-8PU421947Y7844259NFPDF2Y',
'custom_id': 'richard.dennis.spencer@gmail.com'
});
},
onApprove: function(data, actions) {
alert(data.subscriptionID); // You can add optional success message for the subscriber here
}
}).render('#paypal-button-container-P-8PU421947Y7844259NFPDF2Y'); // Renders the PayPal button
</script>
''';



Widget activateShowPayPalButton(){
  // print('(PWT21)${(mapppedResponse['links'] as List)[1]['href']}');
  ui.platformViewRegistry.registerViewFactory(
    'hello-html',
        (int viewId) => IFrameElement()
      ..width = '640'
      ..height = '360'
      //..src = 'https://tin.syi.mybluehost.me/hyperbook/assets/assets/html/sub1.html'
        ..srcdoc = payPalButtonsHtml3
    //(mapppedResponse['links'] as List)[1]['href']
      ..style.border = 'none'
      ..style.width = '100%'
      ..style.height = '100%',
  );
  print('(PWT22)');
  // runApp(
    return Padding(
      padding: EdgeInsets.all(25),
      child: SizedBox(
        width: 640,
        height: 360,
        child: HtmlElementView(viewType: 'hello-html'),
      ),
    );
 // );
  print('(PWT23)');
}