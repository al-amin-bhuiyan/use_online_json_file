import 'dart:convert';
import 'package:http/http.dart' as http;
import 'person.dart';

class localService {
  Future<List<person>> fetchData() async {
    final url = Uri.parse(
      'https://gist.githubusercontent.com/al-amin-bhuiyan/c8cb31b8b5d1ad7a4f4ec5d2b904e2de/raw/data.json'
      ,
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> fromjson = json.decode(response.body);
      return fromjson.map((element) => person.named(element)).toList();
    } else {
      throw Exception("Error fetching data: ${response.statusCode}");
    }
  }
}
