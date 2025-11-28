import 'package:flutter/material.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  String _image = '';
  String get image => _image;
  set image(String value) {
    _image = value;
  }

  String _image1 = '';
  String get image1 => _image1;
  set image1(String value) {
    _image1 = value;
  }

  String _card = '';
  String get card => _card;
  set card(String value) {
    _card = value;
  }
}
