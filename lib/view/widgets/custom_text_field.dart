import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:work_portal/controller/password_controller.dart';

class CTextField extends StatelessWidget {
  final TextEditingController controller ;
  final String hintText ;
  final IconData icon;
  final PasswordController? passwordProvider;
  final bool isPasswordVisible;
  final bool obscure;
  final Widget? suffix;
  

   CTextField({super.key, required this.controller, required this.hintText, required this.icon, this.isPasswordVisible = false,  this.passwordProvider,  this.obscure = false, this.suffix, });

  @override
  Widget build(BuildContext context) {

    final passwordProvider = Provider.of<PasswordController>(context , listen:  false);
    return  Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 8,
          offset: const Offset(2, 4),
        ),
      ],
    ),
    child: TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.blueAccent),
        suffixIcon: suffix,
        hintText: hintText,
        hintStyle: GoogleFonts.poppins(color: Colors.grey[500]),
        filled: true,
        fillColor: const Color(0xFFF7F9FC),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    )
  );
  }
}