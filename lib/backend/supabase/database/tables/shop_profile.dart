import '../database.dart';

class ShopProfileTable extends SupabaseTable<ShopProfileRow> {
  @override
  String get tableName => 'shop_profile';

  @override
  ShopProfileRow createRow(Map<String, dynamic> data) => ShopProfileRow(data);
}

class ShopProfileRow extends SupabaseDataRow {
  ShopProfileRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ShopProfileTable();

  int get shopId => getField<int>('shop_id')!;
  set shopId(int value) => setField<int>('shop_id', value);

  String get shopName => getField<String>('shop_name')!;
  set shopName(String value) => setField<String>('shop_name', value);

  String? get phoneNumber => getField<String>('phone_number');
  set phoneNumber(String? value) => setField<String>('phone_number', value);

  String? get contactUrl => getField<String>('contact_url');
  set contactUrl(String? value) => setField<String>('contact_url', value);

  String? get website => getField<String>('website');
  set website(String? value) => setField<String>('website', value);

  String? get city => getField<String>('city');
  set city(String? value) => setField<String>('city', value);

  String? get address => getField<String>('address');
  set address(String? value) => setField<String>('address', value);

  String? get postalCode => getField<String>('postal_code');
  set postalCode(String? value) => setField<String>('postal_code', value);

  String? get locationUrl => getField<String>('location_url');
  set locationUrl(String? value) => setField<String>('location_url', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get image => getField<String>('image');
  set image(String? value) => setField<String>('image', value);

  String? get imageView => getField<String>('image_view');
  set imageView(String? value) => setField<String>('image_view', value);
}
