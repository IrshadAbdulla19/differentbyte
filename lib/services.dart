import 'package:differentbyte/usermodel.dart';
import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;

class ApiServices {
 static  Future<UserModel?> searchFuntion(String username) async {
  UserModel? user;
    try {
      var response = await http.get(Uri.parse("https://api.github.com/users/$username"));

      if (response.statusCode == 200) {
        log("the response ${response.body}");
        var data = jsonDecode(response.body);
        log("the response the data $data");
        user = UserModel.fromJson(data);
        log("the user gitting is ${user?.login ?? "name"}");
        return user;
      }
      return null;
    } catch (e) {
      log("the error getting in userdetails get is $e");
      return null;
    }
  }
}