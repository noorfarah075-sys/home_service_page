class ServiceModel {
  final String title;
  final String providerName;
  final double rating;
  final int reviews;
  final double oldPrice;
  final double newPrice;
  final String imageUrl;
  const ServiceModel({
    required this.title,
    required this.providerName,
    required this.rating,
    required this.reviews,
    required this.oldPrice,
    required this.newPrice,
    required this.imageUrl,
  }
      );
}