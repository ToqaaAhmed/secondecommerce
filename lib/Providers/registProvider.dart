import 'package:flutter/material.dart';
import 'package:secondecommerce/Models/registModel.dart';
import 'package:secondecommerce/Services/regidtService.dart';

class RegistProvider extends ChangeNotifier{
  
  RegistModel? registData;
  Future LoginProv({required String email,required String password}) async{
    registData= await RegistService.LoginServ(email: email, password: password);
    notifyListeners();
  }

  Future signUpProv({required String email,required String password,required String name,required String cont}) async{
    registData= await RegistService.signUpServ(email: email, password: password, name: name, cont: cont);
    notifyListeners();
  }
}