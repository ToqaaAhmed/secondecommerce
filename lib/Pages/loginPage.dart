import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:secondecommerce/Pages/homePage.dart';
import 'package:secondecommerce/Pages/singUpPage.dart';
import 'package:secondecommerce/Providers/registProvider.dart';
import 'package:secondecommerce/customWidgets/formWidget.dart';

class LoginPage extends StatelessWidget {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final registProviderObject = Provider.of<RegistProvider>(
      context,
      listen: false,
    );
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Login",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.indigoAccent,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 50),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              border: Border.all(color: Colors.indigoAccent, width: 5),
            ),
            child: Icon(
              Icons.person_outline_outlined,
              color: Colors.indigoAccent,
              size: 130,
            ),
          ),

          Form(
            key: formKey,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  SizedBox(height: 70),
                  FormWidget(
                    label: "Email",
                    icon: Icons.person,
                    controller: emailController,
                    validator: (value) {
                      if (value == null || !value.contains("@")) {
                        return "invalid Email";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 50),
                  FormWidget(
                    label: "Password",
                    icon: Icons.numbers,
                    controller: passwordController,
                    validator: (value) {
                      if (value == null || value.length < 4) {
                        return "invalid password";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 50),
                  ElevatedButton(
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        await registProviderObject.LoginProv(
                          email: emailController.text,
                          password: passwordController.text,
                        );

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: Colors.indigoAccent,

                            content: Center(
                              child: Text(
                                registProviderObject.registData?.message ?? "",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        );
                        if (registProviderObject.registData?.status == true) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => HomePage()),
                          );
                        }
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigoAccent,
                    ),
                    child: Text("Login", style: TextStyle(color: Colors.white)),
                  ),

                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => signUpPage()),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Don't Have an Account?   "),
                        Text(
                          "SIGN Up NOW",
                          style: TextStyle(color: Colors.indigoAccent),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
