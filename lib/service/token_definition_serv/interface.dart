import 'package:jpnese2u/service/token_definition_serv/model.dart';
import 'package:jpnese2u/service/tokenize_serv/model.dart';

abstract class ITokenDefinitionServ {
  Future<List<TokenDefinitionData>?> getTokenDefinition(RawToken token);

  Future<void> dispose();
}
