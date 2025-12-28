// import 'package:flutter/material.dart';
// import 'login_screen.dart'; // To navigate back to login after success

// class ResetPasswordScreen extends StatefulWidget {
//   const ResetPasswordScreen({super.key});

//   @override
//   State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
// }

// class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController _newPasswordController = TextEditingController();
//   final TextEditingController _confirmPasswordController =
//       TextEditingController();
//   bool _isPasswordVisible = false;
//   bool _isConfirmPasswordVisible = false;

//   void _handleResetPassword() {
//     if (_formKey.currentState!.validate()) {
//       // Success Logic
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text("Password Reset Successful!"),
//           backgroundColor: Colors.green,
//         ),
//       );

//       // Navigate back to Login
//       Future.delayed(const Duration(seconds: 1), () {
//         // ignore: use_build_context_synchronously
//         Navigator.of(context).pushAndRemoveUntil(
//           MaterialPageRoute(builder: (context) => const LoginScreen()),
//           (route) => false,
//         );
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 24.0),
//             child: Form(
//               key: _formKey,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   const SizedBox(height: 30),

//                   // --- 1. ILLUSTRATION (Secure Password) ---
//                   const SizedBox(
//                     height: 200,
//                     width: double.infinity,
//                     child: CustomResetPasswordIllustration(),
//                   ),

//                   const SizedBox(height: 20),

//                   // --- 2. TITLE ---
//                   const Text(
//                     "Reset Your Password",
//                     style: TextStyle(
//                       fontSize: 28,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),

//                   const SizedBox(height: 15),

//                   // --- 3. SUBTITLE ---
//                   const Text(
//                     "Create a new password for your\naccount.",
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       fontSize: 14,
//                       color: Colors.black87,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),

//                   const SizedBox(height: 40),

//                   // --- 4. NEW PASSWORD LABEL ---
//                   const Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       "New Password",
//                       style: TextStyle(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 16,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 8),

//                   // --- 5. NEW PASSWORD INPUT ---
//                   TextFormField(
//                     controller: _newPasswordController,
//                     obscureText: !_isPasswordVisible,
//                     validator: (val) => val!.length < 6 ? 'Min 6 chars' : null,
//                     decoration: InputDecoration(
//                       hintText: "Enter new password",
//                       hintStyle: TextStyle(color: Colors.grey[400]),
//                       filled: true,
//                       fillColor: const Color(0xFFF5F5F5),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: BorderSide.none,
//                       ),
//                       contentPadding: const EdgeInsets.symmetric(
//                         horizontal: 16,
//                         vertical: 14,
//                       ),
//                       errorMaxLines: 2,
//                       suffixIcon: IconButton(
//                         icon: Icon(
//                           _isPasswordVisible
//                               ? Icons.visibility
//                               : Icons.visibility_off,
//                           color: Colors.grey,
//                         ),
//                         onPressed: () => setState(
//                           () => _isPasswordVisible = !_isPasswordVisible,
//                         ),
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 20),

//                   // --- 6. CONFIRM PASSWORD LABEL ---
//                   const Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       "Confirm Password",
//                       style: TextStyle(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 16,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 8),

//                   // --- 7. CONFIRM PASSWORD INPUT ---
//                   TextFormField(
//                     controller: _confirmPasswordController,
//                     obscureText: !_isConfirmPasswordVisible,
//                     validator: (val) {
//                       if (val!.isEmpty) return 'Required';
//                       if (val != _newPasswordController.text) {
//                         return 'Passwords do not match';
//                       }
//                       return null;
//                     },
//                     decoration: InputDecoration(
//                       hintText: "Re-enter new password",
//                       hintStyle: TextStyle(color: Colors.grey[400]),
//                       filled: true,
//                       fillColor: const Color(0xFFF5F5F5),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: BorderSide.none,
//                       ),
//                       contentPadding: const EdgeInsets.symmetric(
//                         horizontal: 16,
//                         vertical: 14,
//                       ),
//                       errorMaxLines: 2,
//                       suffixIcon: IconButton(
//                         icon: Icon(
//                           _isConfirmPasswordVisible
//                               ? Icons.visibility
//                               : Icons.visibility_off,
//                           color: Colors.grey,
//                         ),
//                         onPressed: () => setState(
//                           () => _isConfirmPasswordVisible =
//                               !_isConfirmPasswordVisible,
//                         ),
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 40),

//                   // --- 8. RESET BUTTON ---
//                   SizedBox(
//                     width: double.infinity,
//                     height: 50,
//                     child: ElevatedButton(
//                       onPressed: _handleResetPassword,
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFFC8E6C9), // Light Green
//                         foregroundColor: Colors.black,
//                         elevation: 0,
//                         side: const BorderSide(color: Colors.black, width: 1),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(15),
//                         ),
//                       ),
//                       child: const Text(
//                         "Reset Password",
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 30),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ===============================================
// // CUSTOM ILLUSTRATION WIDGET (Secure Password)
// // ===============================================
// class CustomResetPasswordIllustration extends StatelessWidget {
//   const CustomResetPasswordIllustration({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       // 'Center' widget ensures the image is placed exactly in the middle of the screen
//       body: Center(
//         // This is the command to display your image
//         child: Image.asset(
//           'assets/reset_pass.jpg', // Replace with your specific image file name
//           width: 280, // Adjust this width to change the logo size
//           fit: BoxFit.contain,
//         ),
//       ),
//     );
//   }
// }
