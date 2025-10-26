import '../database.dart';

class PromotionServiceTable extends SupabaseTable<PromotionServiceRow> {
  @override
  String get tableName => 'promotion_service';

  @override
  PromotionServiceRow createRow(Map<String, dynamic> data) =>
      PromotionServiceRow(data);
}

class PromotionServiceRow extends SupabaseDataRow {
  PromotionServiceRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PromotionServiceTable();

  int get promoId => getField<int>('promo_id')!;
  set promoId(int value) => setField<int>('promo_id', value);

  int get serviceId => getField<int>('service_id')!;
  set serviceId(int value) => setField<int>('service_id', value);
}
