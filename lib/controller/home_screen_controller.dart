import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:photo_gallery_app/model/photo_model.dart';

class HomeScreenCtrlr with ChangeNotifier {
  List<ProductModel> decodeData = [];
  bool isLoading = false;
  Future fetchData() async {
    final url = Uri.parse("https://picsum.photos/v2/list");
    var response = await http.get(url);
    print('statuscode=${response.statusCode}');
    print('responcebody=${response.body}');
    if (response.statusCode == 200) {
      decodeData = productModelFromJson(response.body);
      notifyListeners();

    } else {
      throw Exception("Failed to load photos");
    }
  }
}
