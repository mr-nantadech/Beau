import '../database.dart';

class UserShopTable extends SupabaseTable<UserShopRow> {
  @override
  String get tableName => 'user_shop';

  @override
  UserShopRow createRow(Map<String, dynamic> data) => UserShopRow(data);
}

class UserShopRow extends SupabaseDataRow {
  UserShopRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => UserShopTable();

  String get userId => getField<String>('user_id')!;
  set userId(String value) => setField<String>('user_id', value);

  int get shopId => getField<int>('shop_id')!;
  set shopId(int value) => setField<int>('shop_id', value);

  String get role => getField<String>('role')!;
  set role(String value) => setField<String>('role', value);

  bool get isActive => getField<bool>('is_active')!;
  set isActive(bool value) => setField<bool>('is_active', value);

  bool get isDefault => getField<bool>('is_default')!;
  set isDefault(bool value) => setField<bool>('is_default', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get createdBy => getField<String>('created_by');
  set createdBy(String? value) => setField<String>('created_by', value);

  DateTime get updatedAt => getField<DateTime>('updated_at')!;
  set updatedAt(DateTime value) => setField<DateTime>('updated_at', value);
}
