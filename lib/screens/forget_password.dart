// ignore_for_file: use_build_context_synchronously

import 'package:academy_instructor/constants.dart';
import 'package:academy_instructor/models/common_functions.dart';
import 'package:academy_instructor/models/update_user_model.dart';
import 'package:academy_instructor/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'auth_screen.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _ForgetPasswordState createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  final scaffoldKey = GlobalKey<ScaffoldState>();

  final _emailController = TextEditingController();
  bool _isLoading = false;

  // ignore: non_constant_identifier_names
  Future<UpdateUserModel?> UpdateUser(String email) async {
    const String apiUrl = "$BASE_URL/api_instructor/forgot_password";

    setState(() {
      _isLoading = true;
    });

    try {
      final response = await http.post(Uri.parse(apiUrl), body: {
        'email': email,
      });

      if (response.statusCode == 200) {
        final String responseString = response.body;

        return updateUserModelFromJson(responseString);
      } else {
        return null;
      }
    } catch (error) {
      const errorMsg = 'Could not reset password!';
      CommonFunctions.showErrorDialog(errorMsg, context);
    }
    setState(() {
      _isLoading = true;
    });
    return null;
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      backgroundColor: kBackgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            SizedBox(
              width: double.infinity,
              height: 650.0,
              child: Form(
                key: globalFormKey,
                child: Column(
                  children: <Widget>[
                    ListTile(
                      // visualDensity: VisualDensity(horizontal: 0, vertical: -4),
                      title: Column(
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const SizedBox(height: 80),
                          Image.asset(
                            'assets/academy_icon.png',
                            fit: BoxFit.cover,
                            height: 35,
                          ),
                          Container(
                            margin: const EdgeInsets.only(bottom: 20.0),
                            padding: const EdgeInsets.symmetric(
                                vertical: 4.0, horizontal: 94.0),
                            child: const Text(
                              'Academy',
                              style: TextStyle(
                                color: kTextColor,
                                fontSize: 25,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                          const SizedBox(height: 40),
                          const Text(
                            "Input valid email to reset password",
                            style: TextStyle(
                                fontWeight: FontWeight.w500,
                                color: Colors.black45,
                                fontSize: 18),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 15.0, right: 15, bottom: 8),
                      child: TextFormField(
                        style: const TextStyle(color: Colors.black),
                        keyboardType: TextInputType.emailAddress,
                        controller: _emailController,
                        // onSaved: (input) => _emailController.text = input,
                        validator: (input) =>
                            !RegExp(r"[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[a-z0-9!#$%&'*+/=?^_`{|}~-]+)*@(?:[a-z0-9](?:[a-z0-9-]*[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?")
                                    .hasMatch(input!)
                                ? "Email Id should be valid"
                                : null,
                        decoration: const InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(15.0)),
                            borderSide:
                                BorderSide(color: Colors.white, width: 2),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(15.0)),
                            borderSide:
                                BorderSide(color: Colors.white, width: 2),
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.white),
                            borderRadius: BorderRadius.all(
                              Radius.circular(5.0),
                            ),
                          ),
                          filled: true,
                          hintStyle:
                              TextStyle(color: Colors.black54, fontSize: 14),
                          hintText: "Email",
                          fillColor: Color(0xFFF7F7F7),
                          contentPadding: EdgeInsets.symmetric(
                              vertical: 17, horizontal: 15),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: _isLoading
                            ? const Center(
                                child: CircularProgressIndicator(),
                              )
                            : MaterialButton(
                                onPressed: () async {
                                  final String email =
                                      _emailController.text.toString();
                                  if (!globalFormKey.currentState!.validate()) {
                                    return;
                                  }
                                  if (email.isNotEmpty) {
                                    final UpdateUserModel? user =
                                        await UpdateUser(email);

                                    CommonFunctions.showSuccessToast(
                                        user!.message.toString());

                                    Navigator.pop(context,
                                        'Password updated successfully');

                                    Navigator.of(context).pushAndRemoveUntil(
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const AuthScreen()),
                                        (Route<dynamic> route) => false);
                                  }
                                },
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 70, vertical: 10),
                                color: kDarkButtonBg,
                                elevation: 0.1,
                                textColor: Colors.white,
                                splashColor: Colors.blueAccent,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.0),
                                  side: const BorderSide(color: kDarkButtonBg),
                                ),
                                child: const Text(
                                  "Reset",
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 18),
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 15),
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
