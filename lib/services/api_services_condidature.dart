import 'dart:convert';
import 'dart:core';

import 'package:http/http.dart';
import 'dart:convert';
import 'dart:core';
import 'dart:developer' as developer;
import 'package:http/http.dart';
class ApiService {
  final httpsUri = Uri(
      scheme: 'http',
      host: '127.0.0.1:8000',
      path: 'api/users',
      fragment: 'numbers');
  Future<List<dynamic>> getAll() async {
    Response res = await get(httpsUri);
    if (res.statusCode == 200) {
      List<dynamic> body = jsonDecode(res.body);
       developer.log('log me', name: 'my.app.category');
       developer.log(body.toString(), name: 'my.app.category');
      return body;
    } else {
      throw "Failed to load cases list";
    }
  }
}


