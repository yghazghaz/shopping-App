class AddItemState {
  final String? imagePath;
  final bool? isLoading;
  final String? selectedCategory;
  final List<String> categories;
  final List<String> size;
  final List<String> colors;
  final bool isDiscounted;
  final String? discountPrice;

  AddItemState({
    this.imagePath,
    this.isLoading = false,
    this.selectedCategory,
    this.categories = const [],
    this.size = const [],
    this.colors = const [],
    this.isDiscounted = false,
    this.discountPrice,
  });

  AddItemState copyWith({
    final String? imagePath,
    final bool? isLoading,
    final String? selectedCategory,
    final List<String>? categories,
    final List<String>? size,
    final List<String>? colors,
    final bool? isDiscounted,
    final String? discountPrice,
  }) {
    return AddItemState(
      categories: categories ?? this.categories,
      colors: colors ?? this.colors,
      discountPrice: discountPrice ?? this.discountPrice,
      isDiscounted: isDiscounted ?? this.isDiscounted,
      isLoading: isLoading ?? this.isLoading,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      size: size ?? this.size,
      imagePath: imagePath ?? this.imagePath,
    );
  }
}
