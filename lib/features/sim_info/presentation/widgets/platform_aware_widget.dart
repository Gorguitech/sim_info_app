import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sim_info_app/core/utils/platform_utils.dart';

class PlatformAwareWidget extends StatelessWidget {
  final WidgetBuilder androidBuilder;
  final WidgetBuilder iosBuilder;

  const PlatformAwareWidget({
    super.key,
    required this.androidBuilder,
    required this.iosBuilder,
  });

  @override
  Widget build(BuildContext context) {
    if (PlatformUtils.isIOS) {
      return iosBuilder(context);
    }
    return androidBuilder(context);
  }
}
