import 'package:flutter/material.dart';

class PasswordController extends ChangeNotifier {
  bool _visible = false;
  bool _isConfirmPasswordVisible = false;


 final TextEditingController passwordController = TextEditingController();

    bool get isConfirmPasswordVisible => _isConfirmPasswordVisible;
  bool get visible => _visible;

  void toggleVisibility(){
    _visible = !_visible;
    notifyListeners();
  }

  void toggleConfirmPasswordVisibility(){
    _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
    notifyListeners();
  }

}