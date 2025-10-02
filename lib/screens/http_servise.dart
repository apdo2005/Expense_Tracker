import 'dart:convert';
import 'dart:math';

import 'package:gaybi/models/expence_model.dart';
import 'package:http/http.dart' as http ;
 

class httprequestexp {
  static const String baseUrl = 'https://68b5d292e5dc090291b048cc.mockapi.io/expenses';

  static Future<List<Expence>> fetchExpences() async {
    var url = Uri.parse(baseUrl);
    var response = await http.get(url);

    if (response.statusCode == 200 || response.statusCode == 201 || response.statusCode == 202) {
      final List listOfMaps = jsonDecode(response.body) as List;
      return listOfMaps.map((e) => Expence.fromMap(e)).toList();
    } else {
      throw Exception('Failed to load data');
    }
  }

  static Future<void> addNewExpense(Expence exp) async {
    var url = Uri.parse(baseUrl);
    await http.post(
      url,
      body: jsonEncode(exp.toMap()),
      headers: {'Content-Type': 'application/json'},
    );
  }

  static Future<void> updateExpense(Expence exp) async {
    var url = Uri.parse('$baseUrl/${exp.id}');
    await http.put(
      url,
      body: jsonEncode(exp.toMap()),
      headers: {'Content-Type': 'application/json'},
    );
  }

  static Future<void> deleteExpense(String id) async {
    var url = Uri.parse('$baseUrl/$id');
    await http.delete(url);
  }

  static Future<void> clearAll() async {
    final expenses = await fetchExpences();
    for (var e in expenses) {
      await deleteExpense(e.id.toString());
    }
  }
}
