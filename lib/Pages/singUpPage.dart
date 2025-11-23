import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:secondecommerce/Providers/registProvider.dart';
import 'package:secondecommerce/customWidgets/formWidget.dart';

class signUpPage extends StatelessWidget {
   final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();
  final contController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final registProviderObject=Provider.of<RegistProvider>(context,listen: false);
    return Scaffold(
       appBar: AppBar(
        title: Text(
          "SignUp",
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
          SizedBox(height: 20,),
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
                  SizedBox(height: 10,),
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
                  SizedBox(height: 30,),
                  FormWidget(
                    label: "Name",
                    icon: Icons.account_circle,
                    controller: nameController,
                    validator: (value) {
                      if (value == null ||value.isEmpty) {
                        return "invalid name";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 30,),
                  FormWidget(
                    label: "Contact",
                    icon: Icons.contact_phone_outlined,
                    controller: contController,
                    validator: (value) {
                      if (value == null ||value.length<4) {
                        return "invalid number";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 30,),
                  FormWidget(
                    label: "Password",
                    icon: Icons.numbers,
                    controller: passwordController,
                    validator: (value) {
                      if (value == null ||value.length<4) {
                        return "invalid password";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 30,),
                  ElevatedButton(onPressed: ()async{
                    if(formKey.currentState!.validate()){
                      await registProviderObject.signUpProv(email: emailController.text, password: passwordController.text, name: nameController.text, cont: contController.text,);
                      
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        backgroundColor: Colors.indigoAccent,
                        content: Center(
                        child: Text(registProviderObject.registData?.message??"",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
                      )));
                      if(registProviderObject.registData?.status==true){
                        Navigator.pop(context);
                      }
                    }
                  },style:  ElevatedButton.styleFrom(backgroundColor: Colors.indigoAccent,),
                   child: Text("SignUP",style: TextStyle(color: Colors.white),) ),
                   
                   TextButton(onPressed: (){
                    Navigator.pop(context);
                   }, child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                    Text("Already Have an Account?   "),
                    Text("LOGIN NOW",style: TextStyle(color: Colors.indigoAccent),),
                   ],))
                  
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}