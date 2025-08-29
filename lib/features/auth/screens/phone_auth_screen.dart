import 'package:firebase_tutorial/features/auth/services/auth_service.dart';
import 'package:flutter/material.dart';

class PhoneAuthScreen extends StatefulWidget {
  const PhoneAuthScreen({super.key});

  @override
  State<PhoneAuthScreen> createState() => _PhoneAuthScreenState();
}

class _PhoneAuthScreenState extends State<PhoneAuthScreen> {
  final phoneController = TextEditingController();
  final otpController = TextEditingController();
  final authService = AuthService();

  String verificationId = "";
  bool otpSent = false;

  void sendOTP() {
    authService.sendOTP(
      phoneNumber: phoneController.text.trim(),
      onCodeSent: (verId) {
        setState(() {
          verificationId = verId;
          otpSent = true;
        });
      },
      onError: (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Error: ${e.message}")));
      },
    );
  }

  void verifyOTP() async {
    try {
      await authService.verifyOTP(verificationId, otpController.text.trim());
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Invalid OTP")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Phone Login")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            if (!otpSent) ...[
              TextField(
                controller: phoneController,
                decoration: InputDecoration(labelText: "Phone (+977XXXXXXXXX)"),
              ),
              SizedBox(height: 16),
              ElevatedButton(onPressed: sendOTP, child: Text("Send OTP")),
            ] else ...[
              TextField(
                controller: otpController,
                decoration: InputDecoration(labelText: "Enter OTP"),
              ),
              SizedBox(height: 16),
              ElevatedButton(onPressed: verifyOTP, child: Text("Verify OTP")),
            ],
          ],
        ),
      ),
    );
  }
}
