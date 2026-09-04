import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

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
