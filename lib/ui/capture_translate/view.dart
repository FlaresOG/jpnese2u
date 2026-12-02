import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import 'package:desktop_multi_window/desktop_multi_window.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jpnese2u/main.dart';
import 'package:jpnese2u/service/ocr_serv/interface.dart';
import 'package:jpnese2u/service/tokenize_serv/interface.dart';
import 'package:jpnese2u/ui/capture_translate/model.dart';
import 'package:jpnese2u/ui/common/loading_widget.dart';
import 'package:jpnese2u/util/app_dirent.dart';
import 'package:screen_capturer/screen_capturer.dart';

import 'package:jpnese2u/theme/app_color.dart';
import 'package:jpnese2u/theme/app_font.dart';
import 'package:jpnese2u/theme/app_text_style.dart';
import 'package:jpnese2u/ui/capture_translate/definition_drawer_cubit.dart';
import 'package:jpnese2u/ui/capture_translate/sentence_panel/definition_card.dart';
import 'package:jpnese2u/ui/capture_translate/sentence_panel/view.dart';
import 'package:jpnese2u/ui/capture_translate/view_model.dart';
import 'package:jpnese2u/ui/common/copy_region/copy_region.dart';
import 'package:jpnese2u/ui/common/copy_region/model.dart';

part 'view.private.dart';

class CaptureTranslateScreen extends StatelessWidget {
  const CaptureTranslateScreen({
    super.key,
    required this.capturedData,
    required this.windowController,
  });

  final CapturedData capturedData;
  final WindowController windowController;

  @override
  Widget build(BuildContext context) {
    return _DepsProvider(
      capturedData: capturedData,
      windowController: windowController,
      builder: (context) {
        final imageBytes = capturedData.imageBytes;

        return Scaffold(
          endDrawer: const _DefinitionListDrawer(),
          body: SingleChildScrollView(
            padding: const .all(20),
            child: Center(
              child: Column(
                spacing: 16,
                crossAxisAlignment: .start,
                children: [
                  if (imageBytes != null) _CaptureImage(imageBytes: imageBytes),
                  BlocBuilder<CaptureTranslateVM, CaptureTranslateState>(
                    builder: (context, state) {
                      final infoSnapshot = state.info;

                      if (infoSnapshot.connectionState != .done) {
                        return const LoadingWidget();
                      }

                      final data = infoSnapshot.data;

                      if (data == null) {
                        return Center(
                          child: Text(
                            "An error occurred!",
                            style: AppTextStyle.f24h36.copyWith(
                              color: AppColor.xFFFF3F3F,
                            ),
                          ),
                        );
                      }

                      return Column(
                        spacing: 12,
                        crossAxisAlignment: .start,
                        children: [
                          SelectableText(
                            data.text ?? '',
                            style: AppTextStyle.f24h32.copyWith(
                              color: AppColor.xFF1B1B22,
                              fontFamily: AppFonts.bizUDPGothic,
                            ),
                          ),
                          ..._buildSentenceWidgets(data),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  List<Widget> _buildSentenceWidgets(CaptureInfo info) {
    final sentences = info.sentences;
    final rawTokens = info.tokens;

    return sentences.map(
      (sentence) {
        final sentenceTokensId = sentence.tokens.tokenIds;

        return SentencePanel(
          sentence: sentence,
          rawTokens: rawTokens
              .where((e) => sentenceTokensId.contains(e.tokenId))
              .toList(),
        );
      },
    ).toList();
  }
}
