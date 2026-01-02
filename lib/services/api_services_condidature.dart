import 'dart:convert';
import 'dart:core';
import 'dart:convert';

import 'package:apppliaction_with_amal/model/Offres.dart';

import 'dart:convert' as convert;
import 'package:http/http.dart' as http;
class ApiService {
  getcondidature()async{
    var url =
    Uri.https('http://127.0.0.1:8000/api/offres', );

    // Await the http get response, then decode the json-formatted response.
    var response = await http.get(url);
    if (response.statusCode == 200) {
      var jsonResponse =
      convert.jsonDecode(response.body) as Map<String, dynamic>;
      var itemCount = jsonResponse['totalItems'];
      print('Number of books about http: $itemCount.');
    } else {
      print('Request failed with status: ${response.statusCode}.');
    }

  }



















 /* final httpsUri = Uri(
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
    }}

  Future<Offres> createOffres(Offres offre) async {
    Map data = {
      'name': offre.name,
      'email': offre.email,
      'phone': offre.phone,
      'country': offre.country,
      'framework': offre.framework,
      'cv': offre.cv,
    };
  final Response response = await post(
 Uri(
  scheme: 'http',
  host: '127.0.0.1:8000',
  path: 'api/users',
  fragment: 'numbers'),
  headers: <String, String>{
  'Content-Type': 'application/json; charset=UTF-8',
  },
  body: jsonEncode(data),
  );
  if (response.statusCode == 200) {
  return Offres.fromJson(json.decode(response.body));
  } else {
  throw Exception('Failed to post cases');
  }
}*/
}


