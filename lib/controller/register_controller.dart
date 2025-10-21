import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class RegisterController with ChangeNotifier {
  // 🔹 Text Controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController employeeIdController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  // 🔹 Password visibility toggles
  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;


  bool _isLoading = false;
  bool get isLoading => _isLoading;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    notifyListeners();
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible = !isConfirmPasswordVisible;
    notifyListeners();
  }

  // 🔹 Firebase instances
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// 🔹 Register user function
 Future<void> registerUser(BuildContext context) async {
  final name = nameController.text.trim();
  final email = emailController.text.trim();
  final employeeId = employeeIdController.text.trim();
  final password = passwordController.text.trim();
  final confirmPassword = confirmPasswordController.text.trim();

  if (name.isEmpty || email.isEmpty || employeeId.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
    _showSnack(context, "Please fill all fields");
    return;
  }

  if (password != confirmPassword) {
    _showSnack(context, "Passwords do not match");
    return;
  }

  try {
 _setLoading(true);

    final userCredential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    await _firestore.collection('employees').doc(userCredential.user!.uid).set({
      'name': name,
      'email': email,
      'employeeId': employeeId,
      'uid': userCredential.user!.uid,
      'createdAt': FieldValue.serverTimestamp(),
    });

    _showSnack(context, "Registration successful 🎉");

    nameController.clear();
    emailController.clear();
    employeeIdController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
  } on FirebaseAuthException catch (e) {
    _showSnack(context, e.message ?? "Registration failed");
  } catch (e) {
    _showSnack(context, "Error: $e");
  } finally {
    _setLoading(false);
  }
}



  void _showSnack(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }
}
