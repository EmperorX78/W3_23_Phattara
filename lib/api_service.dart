import 'dart:convert';

import 'package:w3_phattara_23/user_model.dart';
import 'package:http/http.dart' as http;

class Apiservice {
  static Future<List<Users>> fetchUser() async {
    final response = await http.get(
      Uri.parse("https://696457d5e8ce952ce1f16f04.mockapi.io/users"),
    );

    if(response.statusCode == 200){
      final List data = jsonDecode(response.body);
      return data.map( (e) => Users.fromJson(e)).toList();

    }else{
      throw Exception('โหลดข้อมูลไม่สำเร็จ');
    }

  }
}
