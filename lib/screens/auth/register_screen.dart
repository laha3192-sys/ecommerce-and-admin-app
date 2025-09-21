import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce_and_admin_app/constants/constants.dart';
import 'package:e_commerce_and_admin_app/constants/my_validators.dart';
import 'package:e_commerce_and_admin_app/screens/root_screen.dart';
import 'package:e_commerce_and_admin_app/screens/widgets/loading_manager.dart';
import 'package:e_commerce_and_admin_app/screens/widgets/pick_image_widget.dart';
import 'package:e_commerce_and_admin_app/services/my_app_method.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/animated_text.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/custom_text.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  static const routName = '/RegisterScreen';

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late final TextEditingController _nameController,
      _emailController,
      _passwordController,
      _confirmPasswordController;
  late final FocusNode _nameFocusNode,
      _emailFocusNode,
      _passwordFocusNode,
      _confirmPasswordFocusNode;

  late final GlobalKey<FormState> _formKey = GlobalKey();
  bool obscureText = true;
  bool obscureConfirmPassword = true;
  XFile? _pickedImage;
  bool isLoading = false;
  String? userImageUrl;

  final auth = FirebaseAuth.instance;

  @override
  void initState() {
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();

    //FOCUS NODES
    _nameFocusNode = FocusNode();
    _emailFocusNode = FocusNode();
    _passwordFocusNode = FocusNode();
    _confirmPasswordFocusNode = FocusNode();
    super.initState();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _nameFocusNode.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  Future<void> _registerFun() async {
    FocusScope.of(context).unfocus();
    // لازم اتحقق من الصوره قبل ما احفظ البيانات
    if (_pickedImage == null) {
      MyAppMethod.showErrorOrWarningDialog(
        context: context,
        title: "Make sure to pick up an image",
        function: () {},
      );
      return;
    }

    final isValid = _formKey.currentState!.validate();

    if (isValid) {
      _formKey.currentState!.save();

      try {
        setState(() {
          isLoading = true;
        });
        // final ref = FirebaseStorage.instance
        //     .ref()
        //     .child(kStorgeUsersImages)
        //     .child('${_emailController.text.trim()}.jpg');
        // await ref.putFile(File(_pickedImage!.path));
        // userImageUrl = await ref.getDownloadURL();
        // await auth.createUserWithEmailAndPassword(
        //   email: _emailController.text.trim(),
        //   password: _passwordController.text.trim(),
        // );
        // أولاً: حفظ الصورة محليًا في مجلد التطبيق
        final directory = await getApplicationDocumentsDirectory();
        final String newPath =
            '${directory.path}/${DateTime.now().millisecondsSinceEpoch}.jpg';
        final File newImageFile = await File(_pickedImage!.path).copy(newPath);
        final String localPath = newImageFile.path;

        // تسجيل المستخدم أولًا لو مستخدم أو signup
        UserCredential userCred = await auth.createUserWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        );

        final uid = userCred.user!.uid;
        await FirebaseFirestore.instance.collection(kUsers).doc(uid).set({
          kUserId: uid,
          kUserName: _nameController.text,
          kUserImage: localPath, //_pickedImage!.path
          kUserEmail: _emailController.text.toLowerCase(),
          kCreatedAt: Timestamp.now(),
          kUserWish: [],
          kUserCart: [],
        });

        // دي بكدج انا منزلها بتظهر علي هيئه شعار
        Fluttertoast.showToast(
          msg: "An account has been created",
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
  }

  Future<void> localImagePicker() async {
    final ImagePicker picker = ImagePicker();
    await MyAppMethod.imagePickerDialog(
      context: context,

      cameraFun: () async {
        _pickedImage = await picker.pickImage(source: ImageSource.camera);
        setState(() {});
      },
      galleryFun: () async {
        _pickedImage = await picker.pickImage(source: ImageSource.gallery);
        setState(() {});
      },
      removeFun: () {
        setState(() {
          _pickedImage = null;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: 'Welcome',
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                        CustomText(text: 'Your welcome message', fontSize: 16),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  SizedBox(
                    height: size.width * .3,
                    width: size.width * .3,
                    child: PickImageWidget(
                      pickedImage: _pickedImage,
                      function: () async {
                        await localImagePicker();
                      },
                    ),
                  ),
                  SizedBox(height: 16),
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _nameController,
                          focusNode: _nameFocusNode,
                          textInputAction: TextInputAction.next,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            hintText: "Full name",
                            prefixIcon: Icon(IconlyLight.message),
                          ),
                          validator: (value) {
                            return MyValidators.displayNameValidator(value);
                          },
                          onFieldSubmitted: (value) {
                            // الانتقال من حقل الايميل الي حقل الباسور من الكيبورد
                            FocusScope.of(
                              context,
                            ).requestFocus(_emailFocusNode);
                          },
                        ),
                        SizedBox(height: 16),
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
                          textInputAction: TextInputAction.next,
                          keyboardType: TextInputType.visiblePassword,
                          decoration: InputDecoration(
                            hintText: "Password",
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
                            // الانتقال من حقل الايميل الي حقل الباسور من الكيبورد
                            FocusScope.of(
                              context,
                            ).requestFocus(_confirmPasswordFocusNode);
                          },
                        ),
                        SizedBox(height: 16),
                        TextFormField(
                          obscureText: obscureConfirmPassword,
                          controller: _confirmPasswordController,
                          focusNode: _confirmPasswordFocusNode,
                          textInputAction: TextInputAction.done,
                          keyboardType: TextInputType.visiblePassword,
                          decoration: InputDecoration(
                            hintText: "Confirm Password",
                            prefixIcon: Icon(IconlyLight.lock),
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  obscureConfirmPassword =
                                      !obscureConfirmPassword;
                                });
                              },
                              icon: Icon(
                                obscureConfirmPassword
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                            ),
                          ),
                          validator: (value) {
                            return MyValidators.repeatPasswordValidator(
                              value: value,
                              password: _passwordController.text,
                            );
                          },
                          onFieldSubmitted: (value) {
                            _registerFun();
                          },
                        ),

                        SizedBox(height: 32),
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
                            icon: Icon(IconlyLight.addUser, size: 24),
                            onPressed: () async {
                              _registerFun();
                            },
                            label: Text(
                              'Sign up',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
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
      ),
    );
  }
}
