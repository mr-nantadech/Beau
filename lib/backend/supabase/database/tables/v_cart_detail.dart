import '../database.dart';

class VCartDetailTable extends SupabaseTable<VCartDetailRow> {
  @override
  String get tableName => 'v_cart_detail';

  @override
  VCartDetailRow createRow(Map<String, dynamic> data) => VCartDetailRow(data);
}

class VCartDetailRow extends SupabaseDataRow {
  VCartDetailRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => VCartDetailTable();

  int? get id => getField<int>('id');
  set id(int? value) => setField<int>('id', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  int? get promoId => getField<int>('promo_id');
  set promoId(int? value) => setField<int>('promo_id', value);

  String? get promoName => getField<String>('promo_name');
  set promoName(String? value) => setField<String>('promo_name', value);

  int? get shopId => getField<int>('shop_id');
  set shopId(int? value) => setField<int>('shop_id', value);

  String? get shopName => getField<String>('shop_name');
  set shopName(String? value) => setField<String>('shop_name', value);

  String? get picture => getField<String>('picture');
  set picture(String? value) => setField<String>('picture', value);

  int? get quantity => getField<int>('quantity');
  set quantity(int? value) => setField<int>('quantity', value);

  int? get unitPrice => getField<int>('unit_price');
  set unitPrice(int? value) => setField<int>('unit_price', value);

  int? get lineTotal => getField<int>('line_total');
  set lineTotal(int? value) => setField<int>('line_total', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);

  DateTime? get addedAt => getField<DateTime>('added_at');
  set addedAt(DateTime? value) => setField<DateTime>('added_at', value);
}
