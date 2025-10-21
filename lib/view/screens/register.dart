import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:work_portal/constant/media_query.dart';
import 'package:work_portal/controller/auth_controller.dart';
import 'package:work_portal/controller/register_controller.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final md = MediaQueryHelper(context);
    final register = Provider.of<RegisterController>(context);

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4A90E2), Color(0xFF357ABD)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: md.screenHeight * 0.02),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              width: md.screenWidth,
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 40),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 25,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Consumer<RegisterController>(
                builder: (context, registerController, child) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Create Your Account",
                        style: GoogleFonts.poppins(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.blueAccent.shade700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Join the team — Register as an Employee",
                        style: GoogleFonts.poppins(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 30),

                      // Name Field
                      _buildTextField(
                        controller: register.nameController,
                        hint: "Full Name",
                        icon: Icons.person_outline_rounded,
                      ),
                      const SizedBox(height: 15),

                      // Email Field
                      _buildTextField(
                        controller: register.emailController,
                        hint: "Email",
                        icon: Icons.email_outlined,
                      ),
                      const SizedBox(height: 15),

                      // Employee ID
                      _buildTextField(
                        controller: register.employeeIdController,
                        hint: "Employee ID (e.g. EMP1023)",
                        icon: Icons.badge_outlined,
                      ),
                      const SizedBox(height: 15),

                      // Password Field
                      _buildTextField(
                        controller: register.passwordController,
                        hint: "Password",
                        icon: Icons.lock_outline_rounded,
                        obscure: !register.isPasswordVisible,
                        suffix: IconButton(
                          icon: Icon(
                            register.isPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: Colors.grey,
                          ),
                          onPressed: register.togglePasswordVisibility,
                        ),
                      ),
                      const SizedBox(height: 15),

                      // Confirm Password
                      _buildTextField(
                        controller: register.confirmPasswordController,
                        hint: "Confirm Password",
                        icon: Icons.lock_person_outlined,
                        obscure: !register.isConfirmPasswordVisible,
                        suffix: IconButton(
                          icon: Icon(
                            register.isConfirmPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: Colors.grey,
                          ),
                          onPressed: register.toggleConfirmPasswordVisibility,
                        ),
                      ),

                      const SizedBox(height: 35),

                      // Register Button
                      Consumer2<AuthController, RegisterController>(
                        builder:
                            (context, authController, registerController, _) {
                              return Container(
                                width: double.infinity,
                                height: 55,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFF4A90E2),
                                      Color(0xFF357ABD),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(15),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.blueAccent.withOpacity(0.3),
                                      blurRadius: 12,
                                      offset: const Offset(0, 6),
                                    ),
                                  ],
                                ),
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                  ),
                                  onPressed: authController.isLoading
                                      ? null
                                      : () async {
                                          await authController.registerEmployee(
                                            name: registerController
                                                .nameController
                                                .text,
                                            email: registerController
                                                .emailController
                                                .text,
                                            employeeId: registerController
                                                .employeeIdController
                                                .text,
                                            password: registerController
                                                .passwordController
                                                .text,
                                            confirmPassword: registerController
                                                .confirmPasswordController
                                                .text,
                                            context: context,
                                          );
                                        },
                                  child: authController.isLoading
                                      ? const SizedBox(
                                          height: 24,
                                          width: 24,
                                          child: CircularProgressIndicator(
                                            color: Colors.white,
                                            strokeWidth: 2.5,
                                          ),
                                        )
                                      : Text(
                                          "Register",
                                          style: GoogleFonts.poppins(
                                            color: Colors.white,
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            letterSpacing: 0.5,
                                          ),
                                        ),
                                ),
                              );
                            },
                      ),

                      const SizedBox(height: 25),

                      // Login Redirect
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Already have an account?",
                            style: GoogleFonts.poppins(
                              color: Colors.grey[700],
                              fontSize: 15,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text(
                              "Login",
                              style: GoogleFonts.poppins(
                                color: Colors.blueAccent,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  // 🔹 Common TextField Widget
  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool obscure = false,
    Widget? suffix,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.blueAccent),
        suffixIcon: suffix,
        hintText: hint,
        hintStyle: GoogleFonts.poppins(color: Colors.grey[500]),
        filled: true,
        fillColor: const Color(0xFFF7F9FC),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

// void showLoadingDialog(BuildContext context) {
//   showDialog(
//     barrierDismissible: false, // Prevents closing by tapping outside
//     context: context,
//     builder: (context) {
//       return AlertDialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//         backgroundColor: Colors.white,
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: const [
//             CircularProgressIndicator(color: Color(0xFF4A90E2), strokeWidth: 3),
//             SizedBox(height: 20),
//             Text(
//               "Registering...",
//               style: TextStyle(
//                 fontWeight: FontWeight.w600,
//                 color: Colors.black87,
//               ),
//             ),
//           ],
//         ),
//       );
//     },
//   );
// }
