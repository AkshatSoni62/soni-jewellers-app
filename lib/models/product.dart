class Product {
  final String id;
  final String name;
  final String image;
  final double weight; // weight in grams
  final int price; // price in rupees
  final String purity; // metal purity details (e.g. "22K Gold")
  final String description; // description of the jewellery item
  final String category; // category (e.g. Necklace, Rings, Bangles)
  bool isWishlisted;

  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.weight,
    required this.price,
    required this.purity,
    required this.description,
    required this.category,
    this.isWishlisted = false,
  });
}
