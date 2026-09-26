import 'dart:async';
import 'dart:typed_data';

import 'package:jpnese2u/service/ocr_serv/macos.dart';
import 'package:jpnese2u/service/ocr_serv/winos.dart';
import 'package:jpnese2u/util/constant/constant.dart';
import 'package:methods_mapper/methods_mapper.dart';

part 'interface.g.dart';

@methodMapper
abstract class IOCRService {
  factory IOCRService.platformInstance() {
    if (kIsMacOS) return MacOSOCRService();
    if (kIsWindows) return WinOSOCRService();
    throw UnimplementedError();
  }

  FutureOr<String?> textFromBytes(Uint8List bytes);
}
