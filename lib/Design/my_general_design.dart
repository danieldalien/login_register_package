import 'package:flutter/material.dart';

class MyGeneralDesign{

  /// retruns a vertiacal spacer
  static  Widget heightSpacer({double multiplicator = 1}) {
    return SizedBox(height: 10*multiplicator);
    }
}