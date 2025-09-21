import 'package:e_commerce_and_admin_app/constants/my_validators.dart';
import 'package:e_commerce_and_admin_app/services/assets_manager.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/animated_text.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});
  static const routName = '/ForgotPasswordScreen';

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  late final TextEditingController _emailController;
  late final GlobalKey<FormState> _formKey = GlobalKey();

  @override
  void initState() {
    _emailController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _forgetPassFun() async {
    final isVaild = _formKey.currentState!.validate();
    FocusScope.of(context).unfocus();
    if (isVaild) {}
  }

  @override
  Widget build(BuildContext context) {
    final Size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: AnimatedText(
          fontSize: 22,
          appBarText: 'Shop Smart',
          baseColor: Colors.purple,
          highlightColor: Colors.red,
        ),
      ),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 24),
            physics: NeverScrollableScrollPhysics(),
            children: [
              SizedBox(height: 10),
              Image.asset(
                AssetsManager.forgotPassImage,
                width: Size.width * .6,
                height: Size.width * .6,
              ),
              SizedBox(height: 16),
              CustomText(
                text: "Forgot password",
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              CustomText(
                text:
                    'Please enter the email address you\'d like your password reset information sent to',
                fontSize: 14,
              ),
              SizedBox(height: 40),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _emailController,
                      textInputAction: TextInputAction.done,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        prefixIcon: Container(
                          padding: EdgeInsets.all(12),
                          child: Icon(IconlyLight.message),
                        ),
                        hintText: 'MohamedSalah@gamil.com',
                        filled: true,
                      ),
                      validator: (value) {
                        return MyValidators.emailValidator(value);
                      },
                      onFieldSubmitted: (value) {},
                    ),
                    SizedBox(height: 16),
                  ],
                ),
              ),
              SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.all(12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10),
                    ),
                  ),
                  onPressed: () {
                    _forgetPassFun();
                  },
                  icon: Icon(IconlyBold.send),
                  label: Text('Request link', style: TextStyle(fontSize: 20)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
