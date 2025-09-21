import 'package:e_commerce_and_admin_app/services/assets_manager.dart';
import 'package:e_commerce_and_admin_app/utils/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class MyAppMethod {
  static Future<void> showErrorOrWarningDialog({
    required BuildContext context,
    required String title,
    required Function function,
    bool isError = true,
  }) async {
    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(12),
          ),
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,

          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(AssetsManager.warringIcon, height: 60, width: 60),
              CustomText(text: title, fontWeight: FontWeight.w600),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Visibility(
                    visible: !isError,
                    child: TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: CustomText(text: 'Cancel', color: Colors.green),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      function();
                      Navigator.pop(context);
                    },
                    child: CustomText(text: 'Ok', color: Colors.red),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  static Future<void> imagePickerDialog({
    required BuildContext context,
    required Function cameraFun,
    required Function galleryFun,
    required Function removeFun,
  }) async {
    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Center(
            child: CustomText(
              text: 'Choose option',
              fontWeight: FontWeight.bold,
            ),
          ),
          content: SingleChildScrollView(
            child: ListBody(
              children: [
                TextButton.icon(
                  onPressed: () {
                    cameraFun();
                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
                    }
                  },
                  icon: Icon(Icons.camera),
                  label: Text('Camera'),
                ),
                TextButton.icon(
                  onPressed: () {
                    galleryFun();
                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
                    }
                  },
                  icon: Icon(Icons.image),
                  label: Text('Gallery'),
                ),
                TextButton.icon(
                  onPressed: () {
                    removeFun();
                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
                    }
                  },
                  icon: Icon(Icons.remove),
                  label: Text('Remove'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
