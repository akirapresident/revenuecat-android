class ApiResponse<T> {
  final String object;
  final List<T> items;
  final String? nextPage;
  final String url;

  ApiResponse({
    required this.object,
    required this.items,
    this.nextPage,
    required this.url,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJsonT,
  ) {
    return ApiResponse<T>(
      object: json['object'] as String,
      items: (json['items'] as List)
          .map((item) => fromJsonT(item as Map<String, dynamic>))
          .toList(),
      nextPage: json['next_page'] as String?,
      url: json['url'] as String,
    );
  }
}

