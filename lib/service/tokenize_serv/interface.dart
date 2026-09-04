import 'dart:async';

import 'package:jpnese2u/service/tokenize_serv/model.dart';

abstract class ITokenizeServ {
  bool get isAvailable;

  Future<bool> init();

  Future<List<RawToken>> tokenize(String text);

  Future<void> dispose();
}
