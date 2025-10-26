import '../database.dart';

class VPromotionsBotoxTable extends SupabaseTable<VPromotionsBotoxRow> {
  @override
  String get tableName => 'v_promotions_botox';

  @override
  VPromotionsBotoxRow createRow(Map<String, dynamic> data) =>
      VPromotionsBotoxRow(data);
}

class VPromotionsBotoxRow extends SupabaseDataRow {
  VPromotionsBotoxRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => VPromotionsBotoxTable();

  int? get id => getField<int>('id');
  set id(int? value) => setField<int>('id', value);

  String? get promoName => getField<String>('promo_name');
  set promoName(String? value) => setField<String>('promo_name', value);

  int? get price => getField<int>('price');
  set price(int? value) => setField<int>('price', value);

  String? get bestPrice => getField<String>('best_price');
  set bestPrice(String? value) => setField<String>('best_price', value);

  String? get picture => getField<String>('picture');
  set picture(String? value) => setField<String>('picture', value);

  int? get shopId => getField<int>('shop_id');
  set shopId(int? value) => setField<int>('shop_id', value);

  String? get shopName => getField<String>('shop_name');
  set shopName(String? value) => setField<String>('shop_name', value);
}
