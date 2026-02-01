import 'dart:io';

import 'package:flutter/material.dart';

class Camerascreen extends StatefulWidget {
  const Camerascreen({super.key});

  @override
  State<Camerascreen> createState() => _CamerascreenState();
}

class _CamerascreenState extends State<Camerascreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Text("camera"),
      );
  }
}
