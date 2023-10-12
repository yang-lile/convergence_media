import 'package:convergence_media/bootstrap.dart';
import 'package:convergence_media/features/app/app.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';

void main() {
  bootstrap(
    () => DevicePreview(
      builder: (BuildContext context) {
        return const App();
      },
    ),
  );
}
