import 'package:e_commerce_and_admin_app/models/user_model.dart';
import 'package:e_commerce_and_admin_app/providers/theme_provider.dart';
import 'package:e_commerce_and_admin_app/providers/user_provider.dart';
import 'package:e_commerce_and_admin_app/screens/auth/login_screen.dart';
import 'package:e_commerce_and_admin_app/screens/widgets/loading_manager.dart';
import 'package:e_commerce_and_admin_app/screens/widgets/profile_general_body.dart';
import 'package:e_commerce_and_admin_app/services/my_app_method.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/custom_text.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileScreenBody extends StatefulWidget {
  const ProfileScreenBody({super.key, required this.themeProvider});

  final ThemeProvider themeProvider;

  @override
  State<ProfileScreenBody> createState() => _ProfileScreenBodyState();
}

class _ProfileScreenBodyState extends State<ProfileScreenBody>
    with AutomaticKeepAliveClientMixin {
  bool get wantKeepAlive => true;
  User? user = FirebaseAuth.instance.currentUser;
  bool isLoading = true;
  UserModel? userModel;

  Future<void> fetchUserInfo() async {
    if (user == null) {
      setState(() {
        isLoading = false;
      });
      return;
    }
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    try {
      final fetchedUser = await userProvider.fetchUserInfo();
      if (fetchedUser != null) {
        setState(() {
          userModel = fetchedUser;
        });
      }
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
  void initState() {
    fetchUserInfo();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return LoadingManager(
      isLoading: isLoading,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Visibility(
              visible: user == null ? true : false,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: CustomText(
                  text: 'Please login to have ultimate access',
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
            SizedBox(height: 20),
            userModel == null
                ? SizedBox.shrink()
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Theme.of(context).cardColor,
                            border: Border.all(
                              color: Colors.lightBlueAccent,
                              width: 3,
                            ),
                            image: DecorationImage(
                              image: NetworkImage(userModel!.userImage),
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                        SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: userModel!.userName,
                              fontWeight: FontWeight.bold,
                            ),
                            CustomText(
                              text: userModel!.userEmail,
                              fontSize: 14,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
            ProfileGeneralBody(themeProvider: widget.themeProvider, user: user),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(16),
                ),
              ),
              icon: Icon(user == null ? Icons.login : Icons.logout),
              onPressed: () async {
                if (user == null) {
                  await Navigator.pushNamed(context, LoginScreen.routName);
                } else {
                  await MyAppMethod.showErrorOrWarningDialog(
                    context: context,
                    title: 'Are you sure?',
                    function: () async {
                      await FirebaseAuth.instance.signOut();
                      if (!mounted) return;
                      await Navigator.pushNamed(context, LoginScreen.routName);
                    },
                    isError: false,
                  );
                }
              },
              label: Text(user == null ? 'Login' : 'Logout'),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
