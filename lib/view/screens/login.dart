import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:work_portal/constant/media_query.dart';
import 'package:work_portal/controller/password_controller.dart';
import 'package:work_portal/controller/register_controller.dart';
import 'package:work_portal/view/screens/hr_screen.dart';
import 'package:work_portal/view/screens/register.dart';
import 'package:work_portal/view/widgets/custom_text_field.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final md = MediaQueryHelper(context);
    final passwordProvider = Provider.of<PasswordController>(context , listen: false);
    final registerProvider = Provider.of<RegisterController>(context , listen: false);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: Center(
        child: SingleChildScrollView(
          padding:  EdgeInsets.symmetric(horizontal: md.screenHeight * 0.02),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 🌀 Logo
               Icon(Icons.work_outline_rounded,
                  color: Colors.blueAccent, size: md.screenHeight * 0.1),
               SizedBox(height: md.screenHeight * 0.01),
              Text(
                "Work Portal",
                style: GoogleFonts.poppins(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
               SizedBox(height: md.screenHeight * 0.03),

              // 🧑 Employee ID
              CTextField(
                controller: emailController,
                hintText: "Employee ID or Email",
                icon: Icons.badge_outlined,
              ),
               SizedBox(height: md.screenHeight * 0.02),

              // 🔒 Password
              Consumer<RegisterController>(
                builder: (context, registerController, child) {
                  return CTextField(
                      controller: registerProvider.passwordController,
                      hintText: "Password",
                      icon: Icons.lock_outline_rounded,
                      obscure: !registerProvider.isPasswordVisible,
                      suffix: IconButton(
                        icon: Icon(
                          registerProvider.isPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: Colors.grey,
                        ),
                        onPressed: registerProvider.togglePasswordVisibility,
                      ),
                    );
                },
                
              ),
               SizedBox(height: md.screenHeight * 0.01),

              // Forgot Password
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () {},
                  child: Text(
                    "Forgot Password?",
                    style: GoogleFonts.poppins(
                      color: Colors.blueAccent,
                      fontSize: md.screenWidth * 0.035,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
               SizedBox(height: md.screenHeight * 0.03),

              // 🔘 Login Button
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const HRDashboardScreen()),
                  );
                },
                child: Container(
                  width: double.infinity,
                  padding:  EdgeInsets.symmetric(vertical: md.screenWidth * 0.04),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF4A90E2), Color(0xFF007AFF)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blueAccent.withValues(),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      "Login",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: md.screenWidth * 0.04,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
               SizedBox(height: md.screenHeight * 0.02),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don’t have an account?",
                    style: GoogleFonts.poppins(color: Colors.grey[700]),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const RegisterScreen()),
                      );
                    },
                    child: const Text(
                      "Register",
                      style: TextStyle(
                        color: Colors.blueAccent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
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