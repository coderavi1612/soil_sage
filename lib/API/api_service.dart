import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://localhost:3000/api/";

  
  static Future<http.Response> callPostApi(Object param, String endPoint ) async {
     print("param = $param");
    print(endPoint);
    final url = Uri.parse("$baseUrl$endPoint");
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(param),
    );
   
    if (response.statusCode != 200) {
      throw Exception('Failed to call API: ${response.statusCode} - ${response.body}');
    }else if (response.body.isEmpty) {
      throw Exception('Empty response from API');
    }else {
      print("Response: ${response.body}");
    }
    return response;
  }
  static Future<http.Response> callGetApi(String endPoint ) async {
    print(endPoint);
    final url = Uri.parse("$baseUrl$endPoint");
    final response = await http.get(
      url,
      headers: {'Content-Type': 'application/json'},
    );
   
    if (response.statusCode != 200) {
      throw Exception('Failed to call API: ${response.statusCode} - ${response.body}');
    }else if (response.body.isEmpty) {
      throw Exception('Empty response from API');
    }else {
      print("Response: ${response.body}");
    }
    return response;
  }
}