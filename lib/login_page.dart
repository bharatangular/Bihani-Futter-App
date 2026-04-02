import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pinput/pinput.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'layout/admin_layout.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  
  String _verificationId = '';
  bool _isLoading = false;
  bool _isOtpSent = false;
  int _resendTimer = 60;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _loadStoredPhoneNumber();
  }

  Future<void> _loadStoredPhoneNumber() async {
    final prefs = await SharedPreferences.getInstance();
    final phone = prefs.getString('last_phone_number');
    if (phone != null && phone.isNotEmpty) {
      setState(() {
        _phoneController.text = phone;
      });
    }
  }

  Future<void> _savePhoneNumber() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('last_phone_number', _phoneController.text);
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    setState(() {
      _resendTimer = 60;
    });
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_resendTimer > 0) {
        setState(() => _resendTimer--);
      } else {
        _timer?.cancel();
      }
    });
  }

  Future<void> _sendOTP() async {
    if (_phoneController.text.isEmpty || _phoneController.text.length < 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid phone number')),
      );
      return;
    }

    setState(() => _isLoading = true);

    // Bypassing Firebase Auth for testing
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
    
    setState(() {
      _isOtpSent = true;
      _isLoading = false;
      _verificationId = "mock_id"; // Not used but keeping for state consistency
    });
    
    _startTimer();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Demo Mode: Use 123456 as OTP')),
    );
  }

  Future<void> _verifyOTP() async {
    if (_otpController.text.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter the 6-digit OTP')),
      );
      return;
    }

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1)); // Simulate check

    if (_otpController.text == '123456') {
      await _savePhoneNumber();
      _navigateToDashboard();
    } else {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid OTP. Please use 123456 for demo.')),
      );
    }
  }

  void _navigateToDashboard() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const AdminLayout(initialIndex: 0)),
    );
  }

  @override
  Widget build(BuildContext context) {
    const Color darkBlue = Color(0xFF0F204C);
    const Color inputGrey = Color(0xFFEEEEEE);
    const Color lightBlueBtn = Color(0xFFA5BFFB);

    final defaultPinTheme = PinTheme(
      width: 50,
      height: 55,
      textStyle: const TextStyle(fontSize: 20, color: darkBlue, fontWeight: FontWeight.bold),
      decoration: BoxDecoration(
        color: inputGrey,
        borderRadius: BorderRadius.circular(12),
      ),
    );

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFEBEFF7), Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Logo Box
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(13),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Icon(Icons.architecture, size: 40, color: darkBlue),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  const Text(
                    'Bihani Enterprises',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: darkBlue),
                  ),
                  const SizedBox(height: 4),
                  
                  const Text(
                    'ARCHITECTURAL INTELLIGENCE ASO',
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, letterSpacing: 1.2, color: Colors.black54),
                  ),
                  const SizedBox(height: 40),
                  
                  Container(
                    padding: const EdgeInsets.all(24.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withAlpha(10), blurRadius: 15, offset: const Offset(0, 8)),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _isOtpSent ? 'Verify OTP' : 'Welcome Back',
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _isOtpSent 
                            ? 'Enter the 6-digit code sent to +91 ${_phoneController.text}'
                            : 'Please enter your mobile number to continue.',
                          style: const TextStyle(fontSize: 14, color: Colors.black54, height: 1.4),
                        ),
                        const SizedBox(height: 32),
                        
                        if (!_isOtpSent) ...[
                          const Text(
                            'MOBILE NUMBER',
                            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.0, color: Colors.black54),
                          ),
                          const SizedBox(height: 8),
                          AutofillGroup(
                            child: Container(
                              decoration: BoxDecoration(color: inputGrey, borderRadius: BorderRadius.circular(12)),
                              child: TextField(
                                controller: _phoneController,
                                keyboardType: TextInputType.phone,
                                autofillHints: const [AutofillHints.telephoneNumber],
                                style: const TextStyle(fontSize: 16, color: Colors.black87),
                                decoration: const InputDecoration(
                                  hintText: '9462******',
                                  prefixText: '+91 ',
                                  prefixStyle: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
                                  prefixIcon: Icon(Icons.phone_iphone, color: Colors.black54),
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: ElevatedButton(
                              onPressed: _isLoading ? null : _sendOTP,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: darkBlue,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: _isLoading 
                                ? Center(child: SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)))
                                : const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text('Send OTP', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                                      SizedBox(width: 8),
                                      Icon(Icons.arrow_forward, size: 20),
                                    ],
                                  ),
                            ),
                          ),
                        ] else ...[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'ENTER OTP',
                                style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black54),
                              ),
                              GestureDetector(
                                onTap: _resendTimer == 0 ? _sendOTP : null,
                                child: Text(
                                  _resendTimer > 0 ? 'Resend in 00:${_resendTimer.toString().padLeft(2, '0')}' : 'Resend Now',
                                  style: TextStyle(
                                    fontSize: 12, 
                                    color: _resendTimer > 0 ? Colors.black87 : darkBlue,
                                    fontWeight: _resendTimer == 0 ? FontWeight.bold : FontWeight.normal,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Center(
                            child: Pinput(
                              length: 6,
                              controller: _otpController,
                              defaultPinTheme: defaultPinTheme,
                              separatorBuilder: (index) => const SizedBox(width: 8),
                              onCompleted: (pin) => _verifyOTP(),
                            ),
                          ),
                          const SizedBox(height: 32),
                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: ElevatedButton(
                              onPressed: _isLoading ? null : _verifyOTP,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: lightBlueBtn,
                                foregroundColor: darkBlue,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: _isLoading 
                                ? Center(child: SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: darkBlue, strokeWidth: 2)))
                                : const Text('Verify & Login', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Center(
                            child: TextButton(
                              onPressed: () => setState(() => _isOtpSent = false),
                              child: const Text('Change Number', style: TextStyle(color: Colors.black54)),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  RichText(
                    textAlign: TextAlign.center,
                    text: const TextSpan(
                      text: 'By continuing, you agree to our ',
                      style: TextStyle(fontSize: 12, color: Colors.black54),
                      children: [
                        TextSpan(text: 'Terms of Service', style: TextStyle(fontWeight: FontWeight.bold, color: darkBlue)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
