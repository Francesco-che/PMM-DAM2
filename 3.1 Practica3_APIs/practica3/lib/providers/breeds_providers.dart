import 'package:flutter/material.dart';

import 'dart:convert' as convert;
import 'package:http/http.dart' as http;
import 'package:movies_app/models/models.dart';

class BreedsProvider extends ChangeNotifier {
  String _baseUrl = 'api.thedogapi.com';
  String _apiKey = 'live_4YoVvOP6PoTuntfbyqxOnG4XNIbUHEYeV4pegepKOvFnJEWCdv5mzkXSP6OqLOgF';

  List<Breed> initialBreeds = [];
  List<Breed> moreBreeds = [];

  BreedsProvider() {
    print('BreedsProvider inicializado');
    this.getInitialBreeds();
    getMoreBreeds();
  }


  getInitialBreeds() async {
    print('getInitialBreeds');
    var url = Uri.https(_baseUrl, 'v1/breeds',
        {'api_key': _apiKey, 'limit': '10', 'page': '0'});

    // Await the http get response, then decode the json-formatted response.
    final result = await http.get(url);
    final List<dynamic> decodedData = convert.jsonDecode(result.body);

    initialBreeds = decodedData.map((item) => Breed.fromMap(item)).toList();
    notifyListeners();
  }



  getMoreBreeds() async {
    var url = Uri.https(_baseUrl, 'v1/breeds',
        {'api_key': _apiKey, 'limit': '20', 'page': '1'});

    final response = await http.get(url);
    final List<dynamic> decodedData = convert.jsonDecode(response.body);

    moreBreeds = decodedData.map((item) => Breed.fromMap(item)).toList();
    notifyListeners();
  }

}
