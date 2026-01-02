import 'dart:convert';

import 'package:apppliaction_with_amal/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ImageButton extends StatelessWidget {
  final VoidCallback onPressed;
  final Widget child;

  ImageButton({required this.onPressed, required this.child});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: child,
    );
  }}