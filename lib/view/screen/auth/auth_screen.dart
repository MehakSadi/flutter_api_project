import 'package:flutter/material.dart';
import 'package:flutter_api_project/controller/logIn_controller.dart';
import 'package:flutter_api_project/controller/registration_controller.dart';
import 'package:flutter_api_project/view/screen/auth/input_textfield.dart';
import 'package:flutter_api_project/view/screen/auth/submit_button.dart';
import 'package:get/get.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  RegistrationController registrationController = Get.put(
    RegistrationController(),
  );
  LoginController loginController = Get.put(LoginController());

  var islogin = false.obs;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: Obx(
              () => Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 30),
                  Container(
                    child: Text(
                      'WELCOME',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      MaterialButton(
                        color: islogin.value ? Colors.white : Colors.amber,
                        onPressed: () {
                          islogin.value = false;
                        },
                        child: Text('Register'),
                      ),

                      SizedBox(width: 12),
                      MaterialButton(
                        color: islogin.value ? Colors.white : Colors.amber,
                        onPressed: () {
                          islogin.value = true;
                        },
                        child: Text('LogIn'),
                      ),
                    ],
                  ),

                  SizedBox(height: 80),
                  islogin.value ? loginwidge() : registerwidge(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget registerwidge() {
    return Column(
      children: [
        InputTextFieldWidget(
          textEditingController: registrationController.namecontroller,
          hintText: 'name',
        ),

        SizedBox(height: 20),
        InputTextFieldWidget(
          textEditingController: registrationController.emailcontroller,
          hintText: 'email',
        ),

        SizedBox(height: 20),
        InputTextFieldWidget(
          textEditingController: registrationController.passwordcontroller,
          hintText: 'passsword',
        ),
        SizedBox(height: 20),
        SubmitButton(
          onpressed: () => registrationController.registerWithEmail(),
          title: 'Register',
        ),
      ],
    );
  }

  Widget loginwidge() {
    return Column(
      children: [
        InputTextFieldWidget(
          textEditingController: loginController.emailcontroller,
          hintText: 'email',
        ),
        SizedBox(height: 20),
        InputTextFieldWidget(
          textEditingController: loginController.passwordcontroller,
          hintText: 'password',
        ),
        SizedBox(height: 20),
        SubmitButton(onpressed: loginController.loginWithEmail, title: 'LogIn'),
      ],
    );
  }
}
