import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:work_portal/model/register_model.dart';

class AuthController with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  /// Register a new employee
  Future<void> registerEmployee({
    required String name,
    required String email,
    required String employeeId,
    required String password,
    required String confirmPassword,
    required BuildContext context,
  }) async {
    if (name.isEmpty ||
        email.isEmpty ||
        employeeId.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    if (password != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Passwords do not match")),
      );
      return;
    }

    try {
      _setLoading(true); // ✅ Start loading

      // Firebase Auth create user
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      // Save user to Firestore
      UserModel newUser = UserModel(
        name: name,
        email: email,
        employeeId: employeeId,
        uid: userCredential.user!.uid,
      );

      await _firestore
          .collection('employees')
          .doc(userCredential.user!.uid)
          .set(newUser.toJson());

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Employee registered successfully!")),
      );

      // ✅ Pop to previous screen (e.g., Login)
      Navigator.pop(context);
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? "Registration failed")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    } finally {
      _setLoading(false); // ✅ Stop loading
    }
  }
}
