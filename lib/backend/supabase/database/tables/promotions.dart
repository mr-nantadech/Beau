import '../database.dart';

class PromotionsTable extends SupabaseTable<PromotionsRow> {
  @override
  String get tableName => 'promotions';

  @override
  PromotionsRow createRow(Map<String, dynamic> data) => PromotionsRow(data);
}

class PromotionsRow extends SupabaseDataRow {
  PromotionsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PromotionsTable();

  int get promoId => getField<int>('promo_id')!;
  set promoId(int value) => setField<int>('promo_id', value);

  String get promoName => getField<String>('promo_name')!;
  set promoName(String value) => setField<String>('promo_name', value);

  int get price => getField<int>('price')!;
  set price(int value) => setField<int>('price', value);

  int? get shopId => getField<int>('shop_id');
  set shopId(int? value) => setField<int>('shop_id', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get shopName => getField<String>('shop_name');
  set shopName(String? value) => setField<String>('shop_name', value);

  String? get bestPrice => getField<String>('best_price');
  set bestPrice(String? value) => setField<String>('best_price', value);

  String? get picture => getField<String>('picture');
  set picture(String? value) => setField<String>('picture', value);

  String? get pictureBackup => getField<String>('picture_backup');
  set pictureBackup(String? value) => setField<String>('picture_backup', value);
}
