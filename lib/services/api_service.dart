// import 'dart:convert';
// import 'package:http/http.dart' as http;

// class ApiService {
//   static Future<List<dynamic>> fetchProducts() async {
//     final response = await http.get(
//       Uri.parse('https://api.pexels.com/v1/search?query=fashion'),
//       headers: {
//         'Authorization': 'stqnE6NRiJHlQrujluYzVMbAtbA8YD7gbvZeZCPJjUBq4WArjjIq97mm',
//       },
//     );

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       return data['photos'];
//     } else {
//       throw Exception('Failed to load images');
//     }
//   }
// }