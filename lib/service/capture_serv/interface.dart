import 'package:screen_capturer/screen_capturer.dart';

abstract class ICaptureServ {
  Future<CapturedData?> capture();
}
