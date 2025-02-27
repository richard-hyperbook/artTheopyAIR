// Automatic FlutterFlow imports
import 'package:flutter/material.dart';

import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

// Automatic FlutterFlow imports
import 'permissions.dart';

// Begin custom widget code
class SelectHyperbookTypeOLD extends StatefulWidget {
  const SelectHyperbookTypeOLD({
    super.key,
    this.width,
    this.height,
    this.hyperbookTypeNumber,
  });

  final double? width;
  final double? height;
  final int? hyperbookTypeNumber;

  @override
  _SelectHyperbookTypeOLDState createState() =>
      _SelectHyperbookTypeOLDState();
}

int _keyValue = 1;

class _SelectHyperbookTypeOLDState extends State<SelectHyperbookTypeOLD> {
  HyperbookType? chosenHyperbookType;
  List<HyperbookType>? hyperbookTypeList;
  int kevValue = 1;

  @override
  void initState() {
    super.initState();
  }

  Widget showHyperbookTypeDropdown() {
    //%print('(N351)&$chosenHyperbookType%$hyperbookTypeList');

    return SizedBox(
        width: 400,
        child: Form(
//key: formKey,
            autovalidateMode: AutovalidateMode.disabled,
            child: Row(children: <Widget>[
              Text(
                'Hyperbook type: ',
                style: FlutterFlowTheme.of(context).bodyText2.override(
                  fontFamily: 'Rubik',
                  color: const Color(0xFF323B45),
                ),
              ),
              Expanded(
                flex: 5,
                child: DropdownButton<HyperbookType>(
                  key: ValueKey(widget),
                  value: chosenHyperbookType,
                  hint: const Text('Please select hyperbook type'),

                  items: hyperbookTypeList!
                      .map<DropdownMenuItem<HyperbookType>>((HyperbookType item) {
                    return DropdownMenuItem<HyperbookType>(
                      value: item,
                      child: Text(
                        item.name,
                        // style: FlutterFlowTheme.bodyText1,
                      ),
                    );
                  }).toList(),
                  elevation: 2,
                  onChanged: (HyperbookType? value) {
                    setState(() {
                      chosenHyperbookType = value;
                      FFAppState().chosenHyperbookType = chosenHyperbookType!;
                    });

                    //%print('(N352)$chosenHyperbookType');
                    // widget.onChanged(value);
                  },
                  //icon: widget.icon,
                  isExpanded: true,
                  //dropdownColor: widget.fillColor,
                  focusColor: Colors.transparent,
                ),
              ),
              const SizedBox(
                width: 16,
              ),
            ])));
  }

  @override
  Widget build(BuildContext context) {
    Future<List<HyperbookType>> populateHyperbookType() async {
    //  if ((hyperbookTypeList == null) || (hyperbookTypeList!.isEmpty)) {
    //    //%print('(N310-1)');
    //    hyperbookTypeList = hyperbookTypes;
    //    //%print('(N357)$hyperbookTypes');
   //     chosenHyperbookType = hyperbookTypeList![chosenHyperbookType];
   //     FFAppState().chosenHyperbookType = chosenHyperbookType!;
  //   }
      return hyperbookTypeList!;
    }

    return FutureBuilder<void>(
        future: populateHyperbookType(),
        builder: (BuildContext context, AsyncSnapshot<void> snapshot) {
          if (snapshot.hasData) {
            //%print('(N356)$hyperbookTypeList£$chosenHyperbookType');
            return showHyperbookTypeDropdown();
          } else {
            return const Center(
              child: SizedBox(
                width: 50,
                height: 50,
                child: CircularProgressIndicator(
                  color: Colors.pink,
                ),
              ),
            );
          }
        });
  }
}
