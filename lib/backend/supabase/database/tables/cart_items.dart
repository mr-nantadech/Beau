import '../database.dart';

class CartItemsTable extends SupabaseTable<CartItemsRow> {
  @override
  String get tableName => 'cart_items';

  @override
  CartItemsRow createRow(Map<String, dynamic> data) => CartItemsRow(data);
}

class CartItemsRow extends SupabaseDataRow {
  CartItemsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CartItemsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  String get userId => getField<String>('user_id')!;
  set userId(String value) => setField<String>('user_id', value);

  int get promoId => getField<int>('promo_id')!;
  set promoId(int value) => setField<int>('promo_id', value);

  int get quantity => getField<int>('quantity')!;
  set quantity(int value) => setField<int>('quantity', value);

  DateTime? get addedAt => getField<DateTime>('added_at');
  set addedAt(DateTime? value) => setField<DateTime>('added_at', value);

  int? get priceAtAdd => getField<int>('price_at_add');
  set priceAtAdd(int? value) => setField<int>('price_at_add', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);
}
