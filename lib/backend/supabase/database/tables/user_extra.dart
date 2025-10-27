import '../database.dart';

class UserExtraTable extends SupabaseTable<UserExtraRow> {
  @override
  String get tableName => 'user_extra';

  @override
  UserExtraRow createRow(Map<String, dynamic> data) => UserExtraRow(data);
}

class UserExtraRow extends SupabaseDataRow {
  UserExtraRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => UserExtraTable();

  String get userId => getField<String>('user_id')!;
  set userId(String value) => setField<String>('user_id', value);

  String get email => getField<String>('email')!;
  set email(String value) => setField<String>('email', value);

  String get role => getField<String>('role')!;
  set role(String value) => setField<String>('role', value);

  String? get phone => getField<String>('phone');
  set phone(String? value) => setField<String>('phone', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get firstName => getField<String>('first_name');
  set firstName(String? value) => setField<String>('first_name', value);

  String? get lastName => getField<String>('last_name');
  set lastName(String? value) => setField<String>('last_name', value);

  String? get fullName => getField<String>('full_name');
  set fullName(String? value) => setField<String>('full_name', value);
}
