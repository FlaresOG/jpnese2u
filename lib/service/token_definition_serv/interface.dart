import 'package:jpnese2u/service/token_definition_serv/model.dart';
import 'package:jpnese2u/service/tokenize_serv/model.dart';

abstract class ITokenDefinitionServ<T extends RawToken> {
  Future<List<TokenDefinitionData>?> getTokenDefinition(T token);

  Future<void> dispose();
}
