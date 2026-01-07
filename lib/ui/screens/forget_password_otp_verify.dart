import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:task_manager/ui/widgets/screens_background.dart';

class ForgetPasswordOtpVerify extends StatefulWidget {
  const ForgetPasswordOtpVerify({super.key});

  @override
  State<ForgetPasswordOtpVerify> createState() =>
      _ForgetPasswordOtpVerifyState();
}

class _ForgetPasswordOtpVerifyState extends State<ForgetPasswordOtpVerify> {
  @override
  Widget build(BuildContext context) {
    void _loginPage(){
      Navigator.pushNamed(context, 'loginPage');
    }
    return Scaffold(
      body: ScreensBackground(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 150),
                Text(
                  'PIN Verification',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 10),
                Text(
                  'A 6 digit OTP sent to your email address',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(color: Colors.grey),
                ),
                const SizedBox(height: 20),
                PinCodeTextField(
                  cursorColor: Colors.black,
                  keyboardType: TextInputType.number,
                  appContext: context,
                  length: 6,
                  obscureText: false,
                  animationType: AnimationType.fade,
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(5),
                    fieldHeight: 50,
                    fieldWidth: 40,
                    activeFillColor: Colors.white,
                    inactiveFillColor: Colors.grey[200],
                    activeColor: Colors.green[600],
                    inactiveColor: Colors.grey[300],
                    selectedColor: Colors.green[800],
                    selectedFillColor: Colors.grey[100],
                    selectedBorderWidth: 2.5,
                  ),
                  animationDuration: Duration(milliseconds: 300),
                  backgroundColor: Colors.transparent,
                  enableActiveFill: true,
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      Navigator.pushNamed(context, 'resetPassword');
                    },
                    child: CircleAvatar(
                      radius: 16,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.arrow_forward_ios,
                        size: 18,
                        color: Colors.green,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                Center(
                  child: Column(
                    children: [
                      RichText(
                        text: TextSpan(
                          text: "Already have an account? ",
                          children: [
                            TextSpan(
                              text: 'Sign In',
                              style: TextStyle(color: Colors.green),
                              recognizer: TapGestureRecognizer()..onTap = _loginPage,
                            ),
                          ],
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
