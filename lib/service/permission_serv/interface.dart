import 'package:jpnese2u/service/permission_serv/macos_service.dart';
import 'package:jpnese2u/service/permission_serv/winos_service.dart';
import 'package:jpnese2u/util/constant/constant.dart';
import 'package:methods_mapper/methods_mapper.dart';
import 'package:permission_handler/permission_handler.dart';

part 'interface.g.dart';

@methodMapper
abstract class IPermissionServ {
  factory IPermissionServ.platformInstance() {
    if (kIsMacOS) return const MacOSPermissionServ();
    if (kIsWindows) return const WinOSPermissionServ();
    throw UnimplementedError();
  }

  Future<PermissionStatus> checkScreenRecord();

  Future<PermissionStatus> requestScreenRecord();
}
