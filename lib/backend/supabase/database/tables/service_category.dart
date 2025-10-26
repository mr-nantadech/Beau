import '../database.dart';

class ServiceCategoryTable extends SupabaseTable<ServiceCategoryRow> {
  @override
  String get tableName => 'service_category';

  @override
  ServiceCategoryRow createRow(Map<String, dynamic> data) =>
      ServiceCategoryRow(data);
}

class ServiceCategoryRow extends SupabaseDataRow {
  ServiceCategoryRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ServiceCategoryTable();

  int get categoryId => getField<int>('category_id')!;
  set categoryId(int value) => setField<int>('category_id', value);

  String get categoryName => getField<String>('category_name')!;
  set categoryName(String value) => setField<String>('category_name', value);

  String get slug => getField<String>('slug')!;
  set slug(String value) => setField<String>('slug', value);
}
