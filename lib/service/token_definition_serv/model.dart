import 'package:json_annotation/json_annotation.dart';

part 'model.g.dart';

@JsonSerializable(explicitToJson: true)
class TokenDefinitionData {
  final String? kanji;
  final String? hiragana;
  final String? typeOfSpeech;
  final List<String>? definitions;
  final List<String>? pitch;
  final List<TokenDefinitionAlternate>? alternates;

  const TokenDefinitionData({
    this.kanji,
    this.hiragana,
    this.typeOfSpeech,
    this.definitions,
    this.pitch,
    this.alternates,
  });

  factory TokenDefinitionData.fromJson(Map<String, dynamic> json) =>
      _$TokenDefinitionDataFromJson(json);

  Map<String, dynamic> toJson() => _$TokenDefinitionDataToJson(this);
}

@JsonSerializable()
class TokenDefinitionAlternate {
  final String? id;
  final String? term;

  const TokenDefinitionAlternate({
    this.id,
    this.term,
  });

  factory TokenDefinitionAlternate.fromJson(Map<String, dynamic> json) =>
      _$TokenDefinitionAlternateFromJson(json);

  Map<String, dynamic> toJson() => _$TokenDefinitionAlternateToJson(this);
}
