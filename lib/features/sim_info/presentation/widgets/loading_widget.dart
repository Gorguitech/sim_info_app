import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import './platform_aware_widget.dart';

class LoadingWidget extends StatelessWidget {
  final String message;

  const LoadingWidget(
      {super.key, this.message = 'Chargement des informations SIM...'});

  @override
  Widget build(BuildContext context) {
    return PlatformAwareWidget(
      androidBuilder: (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
      iosBuilder: (context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CupertinoActivityIndicator(radius: 16),
            const SizedBox(height: 16),
            Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
