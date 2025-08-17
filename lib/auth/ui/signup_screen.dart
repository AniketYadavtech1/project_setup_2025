import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../components/common_button.dart';
import '../../components/common_dropdown.dart';
import '../../components/common_textfield.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_images.dart';
import '../../utils/common_text.dart';
import '../../utils/toast.dart';
import '../model/location_model.dart';
import '../provider/auth_provider.dart';
import 'login_screen.dart';

class SignupScreen extends StatefulWidget {
  SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final formKey = GlobalKey<FormState>();
  final PageController pageController = PageController();
  bool? currentPage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => context.read<AuthProvider>().getServices());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Form(
              key: formKey,
              child: Consumer<AuthProvider>(
                builder: (context, v, child) => Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Container(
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
                        SizedBox(height: 10),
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
                                      fontFamily: 'Poppins',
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
                                      fontFamily: 'Poppins',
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
                    SizedBox(height: 15),
                    CommonTextField(
                      con: v.shopNameCon,
                      hintText: "Shop Name",
                      validator: (value) {
                        if (value == null || value.isEmpty) return "Shop name is required";
                        return null;
                      },
                    ),
                    SizedBox(height: 8),
                    CommonTextField(
                      con: v.sellerNameCon,
                      hintText: "Seller Name",
                      validator: (value) {
                        if (value == null || value.isEmpty) return "Seller name is required";
                        return null;
                      },
                    ),
                    SizedBox(height: 8),
                    CommonTextField(
                      con: v.phoneCon,
                      keyBoardType: TextInputType.number,
                      hintText: "Enter number",
                      inputFormatters: [LengthLimitingTextInputFormatter(10)],
                      validator: (value) {
                        if (value == null || value.isEmpty) return "Phone number is required";
                        return null;
                      },
                    ),
                    SizedBox(height: 8),
                    CommonTextField(
                      con: v.emailController,
                      hintText: "Enter Email",
                      validator: (value) {
                        if (value == null || value.isEmpty) return "Email is required";
                        if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) return "Enter valid email";
                        return null;
                      },
                    ),
                    SizedBox(height: 8),
                    RawAutocomplete<ResultModel>(
                      displayStringForOption: (ResultModel option) => option.formattedAddress ?? '',
                      optionsBuilder: (TextEditingValue textEditingValue) {
                        if (textEditingValue.text.isEmpty || v.locationList.isEmpty) {
                          return const Iterable<ResultModel>.empty();
                        }
                        return v.locationList;
                      },
                      fieldViewBuilder: (BuildContext context, TextEditingController textEditingController,
                              FocusNode focusNode, VoidCallback onFieldSubmitted) =>
                          CommonTextField(
                        con: textEditingController,
                        focusNode: focusNode,
                        labelText: "Address",
                        validator: (value) {
                          if (value == null || value.isEmpty) return "Please enter address";
                          return null;
                        },
                        onChanged: (val) {
                          if (val.isNotEmpty) {
                            v.getPlaces(val);
                          }
                        },
                      ),
                      optionsViewBuilder: (BuildContext context, AutocompleteOnSelected<ResultModel> onSelected,
                              Iterable<ResultModel> options) =>
                          Align(
                        alignment: Alignment.topLeft,
                        child: Material(
                          elevation: 0.4,
                          child: Container(
                            width: MediaQuery.of(context).size.width - 32,
                            child: ListView.builder(
                              padding: EdgeInsets.zero,
                              itemCount: options.length,
                              shrinkWrap: true,
                              itemBuilder: (BuildContext context, int index) {
                                final option = options.elementAt(index);
                                return ListTile(
                                  title: Text(option.formattedAddress ?? "", maxLines: 1),
                                  onTap: () {
                                    onSelected(option);
                                    v.onAddressSelect(option);
                                  },
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    CommonTextField(labelText: "State", readOnly: true, con: v.stateCon),
                    SizedBox(height: 8),
                    CommonTextField(labelText: "City", readOnly: true, con: v.cityCon),
                    SizedBox(height: 8),
                    CommonTextField(con: v.pinCodeCon, readOnly: true, hintText: "Pincode"),
                    SizedBox(height: 8),
                    CommonTextField(
                      con: v.districtCon,
                      readOnly: true,
                      hintText: "District",
                    ),
                    SizedBox(height: 8),
                    CommonTextField(
                      con: v.landmarkCon,
                      hintText: "Landmark",
                      validator: (value) {
                        if (value == null || value.isEmpty) return "Landmark is required";
                        return null;
                      },
                    ),
                    SizedBox(height: 8),
                    CommonDropdown(
                      value: v.selectedRang,
                      items: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15],
                      hintText: "Delivery Rang",
                      validator: (v) {
                        if (v == null) return "Delivery Rang required";
                        return null;
                      },
                      onChanged: (value) => v.changeRang(value),
                    ),
                    SizedBox(height: 8),
                    CommonTextField(
                      con: v.disCon,
                      hintText: "Description",
                      validator: (value) {
                        if (value == null || value.isEmpty) return "Description is required";
                        return null;
                      },
                      contentPadding: EdgeInsets.symmetric(vertical: 40, horizontal: 10),
                    ),
                    SizedBox(height: 8),
                    CommonDropdown(
                      value: v.selectedService,
                      items: v.serviceList,
                      hintText: "Service",
                      displayText: (v) => v.serviceName ?? "",
                      validator: (v) {
                        if (v == null) return "Service is required";
                        return null;
                      },
                      onChanged: (value) => v.onServiceChange(value),
                    ),
                    SizedBox(height: 10),
                    Consumer<AuthProvider>(
                      builder: (context, v, child) => CommonButton(
                        label: "Next",
                        load: v.loadSignup,
                        onPressed: () async {
                          if (formKey.currentState?.validate() ?? false) {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => Document()));
                          }
                        },
                      ),
                    ),
                    SizedBox(height: 10),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(text: "Already Have An account ? ", style: AppText.black14500),
                          TextSpan(
                            text: "Log In ",
                            style: TextStyle(
                              fontSize: 14,
                              fontFamily: 'Poppins',
                              color: Color(0xFF007BFF),
                              fontWeight: FontWeight.w500,
                              decoration: TextDecoration.underline,
                              decorationColor: Color(0xFF007BFF),
                              decorationThickness: 2,
                            ),
                            recognizer: TapGestureRecognizer()..onTap = () => Navigator.pop(context),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ImageWidget extends StatelessWidget {
  final void Function()? onTap;
  final String? title;
  final String? subtitle;
  final File? image;
  const ImageWidget({super.key, this.onTap, this.title, this.image, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 10,
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.blackColor.withOpacity(0.1))),
          child: image != null
              ? Image.file(height: 80, width: MediaQuery.sizeOf(context).width, image!)
              : Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.grey,
                        ),
                      ),
                      child: Center(child: SvgPicture.asset(AppImages.edit)),
                    ),
                    SizedBox(width: 15),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          title ?? "",
                          textAlign: TextAlign.center,
                          style: AppText.black14500,
                        ),
                        SizedBox(height: 12),
                        Text(subtitle ?? "", textAlign: TextAlign.center, style: AppText.black14500),
                      ],
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class Document extends StatelessWidget {
  Document({super.key});

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<AuthProvider>(
        builder: (context, v, child) => SafeArea(
          child: Padding(
            padding: EdgeInsets.all(15),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        height: 48,
                        width: 48,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          image: DecorationImage(
                            image: AssetImage(AppImages.source),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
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
                                    fontFamily: 'Poppins',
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
                                    fontFamily: 'Poppins',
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
                  SizedBox(height: 15),
                  ImageWidget(
                    image: v.sellerImage,
                    title: "Upload Seller Image",
                    subtitle: "click to upload File",
                    onTap: () => v.chooseImage("seller"),
                  ),
                  SizedBox(height: 15),
                  ImageWidget(
                    image: v.shopImage,
                    title: "Upload Shop image",
                    subtitle: "click to upload File",
                    onTap: () => v.chooseImage("shop"),
                  ),
                  SizedBox(height: 15),
                  ImageWidget(
                    image: v.aadharImage,
                    title: "Upload Aadhaar card",
                    subtitle: "click to upload File",
                    onTap: () => v.chooseImage("aadhar"),
                  ),
                  SizedBox(height: 15),
                  ImageWidget(
                    image: v.panImage,
                    title: "Upload ID Proof",
                    subtitle: "click to upload File",
                    onTap: () => v.chooseImage("pan"),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () async {
                          final success = await v.termCondition();
                          if (success) {
                            showDialog(
                              context: context,
                              builder: (context) => SimpleDialog(
                                children: [
                                  Center(
                                    child: Text(
                                      "Terms and conditions",
                                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  SizedBox(height: 25),
                                  Center(child: Text(context.read<AuthProvider>().termInfoModel?.data?.content ?? "")),
                                ],
                              ),
                            );
                          }
                        },
                        child: Text(
                          "Term Condition*",
                          style: AppText.black14400,
                        ),
                      ),
                      Consumer<AuthProvider>(
                        builder: (context, v, child) =>
                            Checkbox(value: v.isSelect, onChanged: (value) => v.onSelect(value)),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Consumer<AuthProvider>(
                    builder: (context, v, child) => CommonButton(
                      label: "Submit",
                      load: v.loadSignup,
                      onPressed: () async {
                        if (formKey.currentState?.validate() ?? false) {
                          if (v.aadharImage != null &&
                              v.sellerImage != null &&
                              v.shopImage != null &&
                              v.panImage != null) {
                            if (v.isSelect) {
                              final success = await context.read<AuthProvider>().signup();
                              if (success) {
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(builder: (context) => LoginScreen()),
                                  (Route<dynamic> route) => false,
                                );
                              }
                            } else {
                              AppUtils.show("Please select accept teams & conditions");
                            }
                          } else {
                            AppUtils.show("Please select all image");
                          }
                        }
                      },
                    ),
                  ),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(text: "Already Have An account ? ", style: AppText.black14400),
                        TextSpan(
                          text: "Log In ",
                          style: TextStyle(
                            fontSize: 14,
                            fontFamily: 'Poppins',
                            color: Color(0xFF007BFF),
                            fontWeight: FontWeight.w500,
                            decoration: TextDecoration.underline,
                            decorationColor: Color(0xFF007BFF),
                            decorationThickness: 2,
                          ),
                          recognizer: TapGestureRecognizer()..onTap = () => Navigator.pop(context),
                        ),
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
