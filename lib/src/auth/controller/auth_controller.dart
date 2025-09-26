import 'package:flutter/material.dart';

class AuthGateController extends ChangeNotifier {
  Duration kAnimationDuriation = Duration(milliseconds: 200);

  bool _isSignIn = true;

  bool get isSignIn => _isSignIn;

  void toggleAuthMode() {
    _isSignIn = !_isSignIn;
    notifyListeners();
  }
}
