import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:secu/core/Route_Manager/Route_Manager.dart';
import 'package:secu/core/validators/validators.dart';
import '../Firebase/firebase_service.dart';
import '../Models/user_model.dart';
import '../core/Colors_Manager/Colors_Manager.dart';
import '../core/Image_Manager/Image_Manager.dart';
import '../core/cutom_Text_field/custom_text_field.dart';
import '../core/ui_dilog/UI_Dilog.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isObscure = true;
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Form(
        key: formkey,
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: Column(
              children: [
                Image.asset(ImageManager.logo, height: 150.h),

                SizedBox(height: 50.h),

                CustumTextField(
                  label: "Email",
                  prefix: const Icon(Icons.email_outlined),
                  controller: emailController,
                  validator: Validators.Validatemail,
                ),

                SizedBox(height: 15.h),

                CustumTextField(
                  label: "Password",
                  prefix: const Icon(Icons.lock_outline),
                  controller: passwordController,
                  isObscure: isObscure,
                  suffix: IconButton(
                    icon: Icon(
                      isObscure ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        isObscure = !isObscure;
                      });
                    },
                  ),
                  validator: Validators.ValidatPassword,
                ),

                SizedBox(height: 10.h),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, RouteManager.forgetpassword);
                    },
                    child: const Text(
                      "Forget Password?",
                      style: TextStyle(
                        color: ColorsManager.green,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 10.h),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: SizedBox(
                    width: double.infinity,
                    height: 50.h,
                    child: ElevatedButton(
                      onPressed: () {
                        login();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorsManager.green,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      child: Text(
                        "Login",
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 20.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don't Have Account ? "),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacementNamed(
                          context,
                          RouteManager.register,
                        );
                      },
                      child: const Text(
                        "Create Account",
                        style: TextStyle(
                          color: ColorsManager.green,
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void login() async{
    if (formkey.currentState?.validate() == false) return;
    try {
      UiDilogs.ShowDilog(context, false);
      UserCredential userCredential=await FirebaseService.login(emailController.text, passwordController.text);
      UserModel.currentuser= await FirebaseService.getuserFromFirestore(userCredential.user!.uid);
      UiDilogs.hideDilog(context);
      Navigator.pushReplacementNamed(context, RouteManager.mainlayout);
      UiDilogs.showToastMessage("Login Successfully", Colors.green);
    } on FirebaseAuthException catch (exception) {
      UiDilogs.hideDilog(context);

      UiDilogs.showToastMessage("Invalid Email or Password", Colors.red);
    }catch(exception)
    {
      UiDilogs.showToastMessage("Failed Registration", Colors.red);
    }

  }
}
