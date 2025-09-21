import 'package:e_commerce_and_admin_app/constants/my_validators.dart';
import 'package:e_commerce_and_admin_app/screens/root_screen.dart';
import 'package:e_commerce_and_admin_app/screens/auth/forgot_password_screen.dart';
import 'package:e_commerce_and_admin_app/screens/auth/register_screen.dart';
import 'package:e_commerce_and_admin_app/screens/widgets/loading_manager.dart';
import 'package:e_commerce_and_admin_app/services/my_app_method.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/animated_text.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/custom_text.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/sign_in_with_google_botton.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:fluttertoast/fluttertoast.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  static const routName = '/LoginScreen';
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final FocusNode _emailFocusNode;
  late final FocusNode _passwordFocusNode;
  late final GlobalKey<FormState> _formKey = GlobalKey();

  bool obscureText = true;

  bool isLoading = false;

  final auth = FirebaseAuth.instance;

  @override
  void initState() {
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _emailFocusNode = FocusNode();
    _passwordFocusNode = FocusNode();
    super.initState();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  Future<void> _loginFun() async {
    FocusScope.of(context).unfocus();

    final isValid = _formKey.currentState!.validate();

    if (isValid) {
      _formKey.currentState!.save();
    }
    try {
      setState(() {
        isLoading = true;
      });
      await auth.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );
      // دي بكدج انا منزلها بتظهر علي هيئه شعار
      Fluttertoast.showToast(
        msg: "Login Successful",
        toastLength: Toast.LENGTH_SHORT,

        textColor: Colors.white,
      );
      //ساعات الـ(widget)  ممكن تكون اتشالت من الشاشة , بس فيه عملية لسه شغالة (زي Future أو async function).
      if (!mounted) return;

      Navigator.pushNamed(context, RootScreen.routName);
    } on FirebaseAuthException catch (e) {
      await MyAppMethod.showErrorOrWarningDialog(
        context: context,
        title: "An error has been occured ${e.message}",
        function: () {},
      );
    } catch (e) {
      await MyAppMethod.showErrorOrWarningDialog(
        context: context,
        title: "An error has been occured $e",
        function: () {},
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        body: LoadingManager(
          isLoading: isLoading,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 50),
                  AnimatedText(
                    appBarText: 'Shop Smart',
                    baseColor: Colors.purple,
                    highlightColor: Colors.red,
                    fontSize: 30,
                  ),
                  SizedBox(height: 16),
                  Align(
                    alignment: AlignmentGeometry.centerLeft,
                    child: CustomText(
                      text: 'Welcome back',
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                  SizedBox(height: 16),
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _emailController,
                          focusNode: _emailFocusNode,
                          textInputAction: TextInputAction.next,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            hintText: "Email address",
                            prefixIcon: Icon(IconlyLight.message),
                          ),
                          validator: (value) {
                            return MyValidators.emailValidator(value);
                          },
                          onFieldSubmitted: (value) {
                            // الانتقال من حقل الايميل الي حقل الباسور من الكيبورد
                            FocusScope.of(
                              context,
                            ).requestFocus(_passwordFocusNode);
                          },
                        ),
                        SizedBox(height: 16),
                        TextFormField(
                          obscureText: obscureText,
                          controller: _passwordController,
                          focusNode: _passwordFocusNode,
                          textInputAction: TextInputAction.done,
                          keyboardType: TextInputType.visiblePassword,
                          decoration: InputDecoration(
                            hintText: "**********",
                            prefixIcon: Icon(IconlyLight.lock),
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  obscureText = !obscureText;
                                });
                              },
                              icon: Icon(
                                obscureText
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                            ),
                          ),
                          validator: (value) {
                            return MyValidators.passwordValidator(value);
                          },
                          onFieldSubmitted: (value) {
                            _loginFun();
                          },
                        ),
                        SizedBox(height: 16),
                        Align(
                          alignment: AlignmentGeometry.centerRight,
                          child: TextButton(
                            style: TextButton.styleFrom(),
                            onPressed: () {
                              Navigator.pushNamed(
                                context,
                                ForgotPasswordScreen.routName,
                              );
                            },
                            child: CustomText(
                              text: "Forgot Password?",
                              textDecoration: TextDecoration.underline,
                              fontStyle: FontStyle.italic,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.all(12),
                              foregroundColor: Colors.white,
                              backgroundColor: Colors.blue,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(12),
                              ),
                            ),
                            icon: Icon(Icons.login),
                            onPressed: () async {
                              _loginFun();
                            },
                            label: Text(
                              'Login',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 16),
                        CustomText(
                          text: "OR CONNECT USING",
                          fontWeight: FontWeight.bold,
                          color: Colors.grey.shade400,
                          fontSize: 20,
                        ),
                        SizedBox(height: 16),
                        SizedBox(
                          height: kBottomNavigationBarHeight + 10,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Expanded(
                                flex: 2,
                                child: SizedBox(
                                  height: kBottomNavigationBarHeight,
                                  child: FittedBox(
                                    child: SignInWithGoogleButton(),
                                  ),
                                ),
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                child: SizedBox(
                                  height: kBottomNavigationBarHeight,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.all(12),
                                      foregroundColor: Colors.white,
                                      backgroundColor: Colors.blue,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadiusGeometry.circular(12),
                                      ),
                                    ),

                                    onPressed: () async {
                                      Navigator.pushNamed(
                                        context,
                                        RootScreen.routName,
                                      );
                                    },
                                    child: Text(
                                      'Guest?',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomText(text: "Don't have account?"),
                            TextButton(
                              style: TextButton.styleFrom(),
                              onPressed: () {
                                Navigator.pushNamed(
                                  context,
                                  RegisterScreen.routName,
                                );
                              },
                              child: CustomText(
                                text: "Sign Up",
                                textDecoration: TextDecoration.underline,
                                fontStyle: FontStyle.italic,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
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
