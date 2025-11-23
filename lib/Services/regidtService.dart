import 'package:dio/dio.dart';
import 'package:secondecommerce/Models/registModel.dart';

class RegistService {
  static Dio dio = Dio();

  static Future LoginServ({
    required String email,
    required String password,
  }) async {
    try {
      Response res = await dio.post(
        "https://ecommerceflutter2.runasp.net/api/Customer/login",
        data: {"Email": email, "Password": password},
      );
      return RegistModel.fromJson(json: res.data);
    } on DioException catch (e) {
      throw Exception(e);
    }
  }

  static Future signUpServ({
    required String email,
    required String password,
    required String name,
    required String cont,
  }) async {
    try {
      Response res = await dio.post(
        "https://ecommerceflutter2.runasp.net/api/Customer/signup",
        data: {
          "Email": email,
          "Password": password,
          "Contact": cont,
          "Name": name,
        },
      );
      return RegistModel.fromJson(json: res.data);
    } on DioException catch (e) {
      throw Exception(e);
    }
  }
}
