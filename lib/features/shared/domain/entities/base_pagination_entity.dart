class BasePaginationEntity<T> {
  final T data;
  final MetaEntity meta;

  BasePaginationEntity({required this.data, required this.meta});
}

class MetaEntity {
  final int total;
  final int page;
  final int size;
  final int totalPages;

  MetaEntity({
    required this.total,
    required this.page,
    required this.size,
    required this.totalPages,
  });
}
