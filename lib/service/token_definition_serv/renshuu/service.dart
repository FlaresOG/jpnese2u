import 'package:jpnese2u/api/renshuu_api/api.dart';
import 'package:jpnese2u/api/renshuu_api/models/extension.dart';
import 'package:jpnese2u/service/token_definition_serv/interface.dart';
import 'package:jpnese2u/service/token_definition_serv/model.dart';
import 'package:jpnese2u/service/tokenize_serv/model.dart';
import 'package:jpnese2u/service/tokenize_serv/sudachi/model.dart';
import 'package:jpnese2u/util/async_guard.dart';

import 'package:jpnese2u/util/extension/async_snapshot_ext.dart';

class RenshuuServ implements ITokenDefinitionServ {
  final RenshuuApi _api;

  RenshuuServ({required RenshuuApi api}) : _api = api;

  String _resolveQuery(RawToken token) {
    if (token is SudachiToken) return token.dictionaryForm;
    return token.surface;
  }

  @override
  Future<List<TokenDefinitionData>?> getTokenDefinition(RawToken token) async {
    final snapshot = await asyncGuard(
      () => _api.wordSearch(
        value: _resolveQuery(token),
        pg: '1',
      ),
    );

    return snapshot.foldOrNull(
      onData: (result) =>
          result.words?.map((e) => e.toTokenDefinitionData()).toList(),
    );
  }

  @override
  Future<void> dispose() => throw UnimplementedError();
}
