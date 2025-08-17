import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:project_setup/auth/ui/signup_screen.dart';
import 'package:provider/provider.dart';

import '../../components/common_button.dart';
import '../../components/common_textfield.dart';
import '../../utils/common_text.dart';
import '../provider/auth_provider.dart';
import 'otp_screen.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) => context.read<AuthProvider>().fetchAuth());
    super.initState();
  }

  final phone = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: formKey,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: SafeArea(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 20),
                      Row(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(left: 16, right: 8),
                            height: 48,
                            width: 48,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              image: const DecorationImage(
                                image: AssetImage('assets/image/logo.png'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(text: "Welcome to ", style: AppText.poppins22500),
                                    TextSpan(
                                      text: "Gote Ja",
                                      style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                        decoration: TextDecoration.underline,
                                        decorationColor: Color(0xff1DAC00),
                                        decorationThickness: 2,
                                      ),
                                    ),
                                    TextSpan(text: "g", style: AppText.poppins22500),
                                    TextSpan(
                                      text: "a",
                                      style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                        decoration: TextDecoration.underline,
                                        decorationColor: Color(0xff1DAC00),
                                        decorationThickness: 2,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text("All your services, one login away!", style: AppText.black14500),
                            ],
                          )
                        ],
                      ),
                      SizedBox(height: 10),
                      SizedBox(height: 10),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                        child: Column(
                          children: [
                            CommonTextField(
                              con: phone,
                              keyBoardType: TextInputType.number,
                              hintText: "Enter phone number",
                              inputFormatters: [LengthLimitingTextInputFormatter(10)],
                              validator: (value) {
                                if (value == null || value.isEmpty) return "Phone number is required";
                                if (value.length != 10) return "Phone number 10 digit number";
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SafeArea(
              left: false,
              right: false,
              top: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                child: Column(
                  children: [
                    Consumer<AuthProvider>(
                      builder: (context, v, child) => CommonButton(
                        label: "Log In",
                        load: v.loadLogin,
                        onPressed: () async {
                          if (formKey.currentState?.validate() ?? false) {
                            final success = await context.read<AuthProvider>().sendOtp(phone.text);
                            if (success) {
                              context.read<AuthProvider>().startTimer();
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (context) => OtpScreen(mobileNumber: phone.text)));
                            }
                          }
                        },
                      ),
                    ),
                    SizedBox(height: 5),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(text: "Don't have an account? ", style: AppText.black14500),
                          TextSpan(
                            text: "Register",
                            style: TextStyle(
                              fontSize: 14,
                              fontFamily: 'Poppins',
                              color: Color(0xFF007BFF),
                              fontWeight: FontWeight.w500,
                              decoration: TextDecoration.underline,
                              decorationColor: Color(0xFF007BFF),
                              decorationThickness: 2,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () => Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => SignupScreen()),
                                  ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
