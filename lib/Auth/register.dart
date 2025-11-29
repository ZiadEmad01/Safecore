import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:secu/core/Route_Manager/Route_Manager.dart';
import '../Firebase/firebase_service.dart';
import '../Models/user_model.dart';
import '../core/Colors_Manager/Colors_Manager.dart';
import '../core/Image_Manager/Image_Manager.dart';
import '../core/cutom_Text_field/custom_text_field.dart';
import '../core/ui_dilog/UI_Dilog.dart';
import '../core/validators/validators.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final repassController = TextEditingController();

  GlobalKey<FormState> formkey = GlobalKey<FormState>();

  bool isPassObscure = true;
  bool isRePassObscure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Form(
        key: formkey,
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Column(
              children: [
                Image.asset(ImageManager.logo, height: 150.h),
                SizedBox(height: 50.h),

                CustumTextField(
                  label: "Name",
                  prefix: const Icon(Icons.person_outline),
                  controller: nameController,
                  validator: Validators.Validatename,
                ),

                SizedBox(height: 15.h),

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
                  controller: passController,
                  isObscure: isPassObscure,
                  validator: Validators.ValidatPassword,
                  suffix: IconButton(
                    icon: Icon(
                      isPassObscure ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        isPassObscure = !isPassObscure;
                      });
                    },
                  ),
                ),

                SizedBox(height: 15.h),

                CustumTextField(
                  label: "Re Password",
                  prefix: const Icon(Icons.lock_outline),
                  controller: repassController,
                  isObscure: isRePassObscure,
                  validator: (v) {
                    if (v!.isEmpty) return "Please re-enter password";
                    if (v != passController.text)
                      return "Passwords do not match";
                    return null;
                  },
                  suffix: IconButton(
                    icon: Icon(
                      isRePassObscure ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        isRePassObscure = !isRePassObscure;
                      });
                    },
                  ),
                ),

                SizedBox(height: 25.h),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: SizedBox(
                    width: double.infinity,
                    height: 50.h,
                    child: ElevatedButton(
                      onPressed: () {
                        createAccount();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorsManager.green,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      child: Text(
                        "Create Account",
                        style: TextStyle(
                          fontSize: 18.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 20.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Already Have Account ? "),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacementNamed(
                          context,
                          RouteManager.login,
                        );
                      },
                      child: const Text(
                        "Login",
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

  void createAccount()async {
    if (formkey.currentState?.validate() == false) return;
    try{
      UiDilogs.ShowDilog(context, false);
      UserCredential userCredential= await FirebaseService.register(emailController.text, passController.text);
      UserModel user=UserModel(id: userCredential.user!.uid, name: nameController.text, email: emailController.text);
      FirebaseService.addUsertofirestore(user);
      UiDilogs.hideDilog(context);
      Navigator.pushReplacementNamed(context, RouteManager.login);
      UiDilogs.showToastMessage("Register successfully", Colors.green);
    }on FirebaseAuthException catch(excption){
      UiDilogs.hideDilog(context);
      UiDilogs.showToastMessage(excption.code, Colors.red);
    }catch(excption){

      UiDilogs.showToastMessage("Connection is not Exist,Failed Registration", Colors.red);
    }
  }
}
