class CategorySliderEntity {
  final int id;
  final int order;
  final MediaEntity media;

  CategorySliderEntity({
    required this.id,
    required this.order,
    required this.media,
  });
}

class MediaEntity {
  final String url;
  final String usage;
  final String key;

  MediaEntity({required this.url, required this.usage, required this.key});
}
