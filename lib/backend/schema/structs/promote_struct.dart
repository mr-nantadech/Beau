// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PromoteStruct extends BaseStruct {
  PromoteStruct({
    int? promoId,
    String? picture,
  })  : _promoId = promoId,
        _picture = picture;

  // "promo_id" field.
  int? _promoId;
  int get promoId => _promoId ?? 0;
  set promoId(int? val) => _promoId = val;

  void incrementPromoId(int amount) => promoId = promoId + amount;

  bool hasPromoId() => _promoId != null;

  // "picture" field.
  String? _picture;
  String get picture => _picture ?? '';
  set picture(String? val) => _picture = val;

  bool hasPicture() => _picture != null;

  static PromoteStruct fromMap(Map<String, dynamic> data) => PromoteStruct(
        promoId: castToType<int>(data['promo_id']),
        picture: data['picture'] as String?,
      );

  static PromoteStruct? maybeFromMap(dynamic data) =>
      data is Map ? PromoteStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'promo_id': _promoId,
        'picture': _picture,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'promo_id': serializeParam(
          _promoId,
          ParamType.int,
        ),
        'picture': serializeParam(
          _picture,
          ParamType.String,
        ),
      }.withoutNulls;

  static PromoteStruct fromSerializableMap(Map<String, dynamic> data) =>
      PromoteStruct(
        promoId: deserializeParam(
          data['promo_id'],
          ParamType.int,
          false,
        ),
        picture: deserializeParam(
          data['picture'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'PromoteStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PromoteStruct &&
        promoId == other.promoId &&
        picture == other.picture;
  }

  @override
  int get hashCode => const ListEquality().hash([promoId, picture]);
}

PromoteStruct createPromoteStruct({
  int? promoId,
  String? picture,
}) =>
    PromoteStruct(
      promoId: promoId,
      picture: picture,
    );
