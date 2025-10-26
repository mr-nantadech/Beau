import '../database.dart';

class VPromotionsVitaminDripTable
    extends SupabaseTable<VPromotionsVitaminDripRow> {
  @override
  String get tableName => 'v_promotions_vitamin_drip';

  @override
  VPromotionsVitaminDripRow createRow(Map<String, dynamic> data) =>
      VPromotionsVitaminDripRow(data);
}

class VPromotionsVitaminDripRow extends SupabaseDataRow {
  VPromotionsVitaminDripRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => VPromotionsVitaminDripTable();

  int? get id => getField<int>('id');
  set id(int? value) => setField<int>('id', value);

  int? get promoId => getField<int>('promo_id');
  set promoId(int? value) => setField<int>('promo_id', value);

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

  int? get serviceId => getField<int>('service_id');
  set serviceId(int? value) => setField<int>('service_id', value);

  String? get serviceName => getField<String>('service_name');
  set serviceName(String? value) => setField<String>('service_name', value);

  int? get categoryId => getField<int>('category_id');
  set categoryId(int? value) => setField<int>('category_id', value);

  String? get categoryName => getField<String>('category_name');
  set categoryName(String? value) => setField<String>('category_name', value);

  String? get categorySlug => getField<String>('category_slug');
  set categorySlug(String? value) => setField<String>('category_slug', value);
}
