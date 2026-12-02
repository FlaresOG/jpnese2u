import 'dart:ui';

import 'package:flutter/foundation.dart';

final kIsMacOS = defaultTargetPlatform == TargetPlatform.macOS;
final kIsWindows = defaultTargetPlatform == TargetPlatform.windows;
const kDefaultWindowSize = Size(900, 700);

const Set<String> kSentenceEnders = {
  '。',
  '？',
  '！',
  '』',
  '」',
  '）',
  '】',
  '…',
};

const asciiToFullWidthPunctuation = {
  '!': '！',
  '?': '？',
  ',': '、',
  '.': '。',
  ':': '：',
  ';': '；',
  '(': '（',
  ')': '）',
  '[': '［',
  ']': '］',
  '{': '｛',
  '}': '｝',
  '<': '＜',
  '>': '＞',
  '"': '＂',
  '\'': '＇',
};
