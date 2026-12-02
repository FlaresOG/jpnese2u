import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import 'package:desktop_multi_window/desktop_multi_window.dart';
import 'package:jpnese2u/main.dart';
import 'package:jpnese2u/service/capture_serv/interface.dart';
import 'package:jpnese2u/service/capture_serv/service.dart';
import 'package:jpnese2u/service/download_serv/service.dart';
import 'package:jpnese2u/service/ocr_serv/interface.dart';
import 'package:jpnese2u/service/permission_serv/interface.dart';
import 'package:jpnese2u/service/token_definition_serv/interface.dart';
import 'package:jpnese2u/service/token_definition_serv/jmdict/service.dart';
import 'package:jpnese2u/service/tokenize_serv/interface.dart';
import 'package:jpnese2u/service/tokenize_serv/sudachi/service.dart';
import 'package:jpnese2u/ui/root_tray/view.dart';

import 'package:jpnese2u/ui/setting/view.dart';
import 'package:jpnese2u/util/app_dirent.dart';
import 'package:screen_capturer/screen_capturer.dart';
import 'package:window_manager/window_manager.dart';

import 'package:jpnese2u/service/window_factory/model.dart';
import 'package:jpnese2u/theme/app_theme.dart';
import 'package:jpnese2u/ui/capture_translate/view.dart';
import 'package:jpnese2u/util/constant/constant.dart';

class WindowFactoryServ {
  const WindowFactoryServ();

  Future<void> routing() async {
    final windowController = await WindowController.fromCurrentEngine();

    if (windowController.arguments.isNotEmpty) {
      final windowArgs = WindowArguments.fromJson(
        jsonDecode(windowController.arguments) as Map<String, dynamic>,
      );

      switch (windowArgs) {
        case CaptureTranslateWindowArguments():
          _showCaptureTranslateWindow(windowController, windowArgs);
          break;

        case SettingWindowArguments():
          _showSettingsWindow(windowController);
          break;
      }

      return;
    }

    _showRootTray();
  }

  Future<void> showCaptureTranslateWindow(CapturedData data) async {
    final args = CaptureTranslateWindowArguments(
      capturedData: data,
    );

    await WindowController.create(
      WindowConfiguration(arguments: jsonEncode(args.toJson())),
    );
  }

  Future<void> showSettingsWindow() async {
    const args = SettingWindowArguments();

    await WindowController.create(
      WindowConfiguration(arguments: jsonEncode(args.toJson())),
    );
  }

  Future<void> _showRootTray() async {
    windowManager.waitUntilReadyToShow(null, windowManager.hide);

    final appDirents = AppDirent();
    final permissionServ = IPermissionServ.platformInstance();
    final tokenizeServ = SudachiTokenizeServ(appDirent: appDirents);
    final captureServ = CaptureServ(appDirents: appDirents);

    sl
      ..registerSingleton<AppDirent>(appDirents)
      ..registerSingleton<IPermissionServ>(permissionServ)
      ..registerSingleton<ITokenizeServ>(
        tokenizeServ,
        dispose: (param) => param.dispose(),
      )
      ..registerSingleton<ICaptureServ>(captureServ);

    await appDirents.init();
    await permissionServ.requestScreenRecord();
    await tokenizeServ.init();

    final tray = RootTray(
      captureServ: captureServ,
      permissionServ: permissionServ,
      tokenizeServ: tokenizeServ,
      windowFactoryServ: sl<WindowFactoryServ>(),
    );

    await tray.initialize();
  }

  void _showCaptureTranslateWindow(
    WindowController windowController,
    CaptureTranslateWindowArguments screenshotArgs,
  ) async {
    windowManager.waitUntilReadyToShow(
      const WindowOptions(size: kDefaultWindowSize, center: true),
      () async {
        await windowManager.show();
        await windowManager.focus();
      },
    );

    final appDirents = AppDirent();
    final ocrServ = IOCRService.platformInstance();
    final tokenizeServ = SudachiTokenizeServ(appDirent: appDirents);

    sl
      ..registerSingleton<AppDirent>(appDirents)
      ..registerSingleton<IOCRService>(ocrServ)
      ..registerSingleton<ITokenizeServ>(
        tokenizeServ,
        dispose: (param) => param.dispose(),
      );

    await appDirents.init();
    await tokenizeServ.init();

    final tokenDefinitionServ = JMDictService();
    await tokenDefinitionServ.init();

    sl.registerSingleton<ITokenDefinitionServ>(
      tokenDefinitionServ,
      dispose: (param) => param.dispose(),
    );

    runApp(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: CaptureTranslateScreen(
          capturedData: screenshotArgs.capturedData,
          windowController: windowController,
        ),
      ),
    );
  }

  void _showSettingsWindow(WindowController windowController) async {
    windowManager.waitUntilReadyToShow(
      const WindowOptions(size: Size(420, 520), center: true),
      () async {
        await windowManager.show();
        await windowManager.focus();
      },
    );

    final appDirents = AppDirent();
    final permissionServ = IPermissionServ.platformInstance();

    sl
      ..registerSingleton<AppDirent>(appDirents)
      ..registerSingleton<IPermissionServ>(permissionServ)
      ..registerSingleton<DownloaderServ>(
        DownloaderServ(appDirents: appDirents),
        dispose: (param) => param.dispose(),
      );

    await appDirents.init();
    await permissionServ.requestScreenRecord();

    runApp(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const SettingScreen(),
      ),
    );
  }
}
