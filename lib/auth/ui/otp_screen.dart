import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';

import '../../components/common_button.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_images.dart';
import '../../utils/common_text.dart';
import '../provider/auth_provider.dart';
import 'new_bottom_bar.dart';

class OtpScreen extends StatelessWidget {
  final String? mobileNumber;
  OtpScreen({super.key, this.mobileNumber});

  final formKey = GlobalKey<FormState>();
  final otp = TextEditingController();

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
                              Text("All your services, one login away!", style: AppText.poppins22500),
                            ],
                          )
                        ],
                      ),
                      SizedBox(height: 10),
                      Image.asset(AppImages.policy),
                      SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                        child: Row(
                          children: [Text("Enter OTP")],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                        child: PinCodeTextField(
                          length: 6,
                          controller: otp,
                          appContext: context,
                          keyboardType: TextInputType.number,
                          animationType: AnimationType.fade,
                          validator: (value) {
                            if (value == null || value == "") return "Please enter otp";
                            if (value.length != 6) return "Please enter 6 digit OTP";
                            return null;
                          },
                          pinTheme: PinTheme(
                            fieldWidth: 50,
                            fieldHeight: 50,
                            inactiveColor: Colors.grey,
                            shape: PinCodeFieldShape.box,
                            borderRadius: BorderRadius.circular(8),
                            selectedColor: AppColors.primaryColor,
                          ),
                          animationDuration: Duration(milliseconds: 300),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Consumer<AuthProvider>(
              builder: (context, v, child) => (v.seconds == 0)
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Don't receive the OTP: "),
                        GestureDetector(
                          onTap: () async {
                            final success = await v.sendOtp(mobileNumber);
                            if (success) {
                              v.startTimer();
                            }
                          },
                          child: Text(
                            "Resend OTP",
                            style: TextStyle(color: AppColors.green),
                          ),
                        ),
                      ],
                    )
                  : Text("Don't receive the OTP: 00:${v.seconds.toString().padLeft(2, '0')}"),
            ),
            SafeArea(
              left: false,
              right: false,
              top: false,
              child: Consumer<AuthProvider>(
                builder: (context, v, child) => Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: CommonButton(
                    label: "Verify",
                    load: v.loadVerifyOtp,
                    onPressed: () async {
                      if (formKey.currentState?.validate() ?? false) {
                        final success =
                            await context.read<AuthProvider>().verifyOtp(phone: mobileNumber, otp: otp.text);
                        if (success) {
                          Navigator.pushAndRemoveUntil(
                              context, MaterialPageRoute(builder: (context) => NewBottomBar()), (route) => false);
                        }
                      }
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
