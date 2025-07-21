// class Product {
//   final int id;
//   final String? title;
//   final String? description;
//   final String? category;
//   final double? price;
//   final double? discountPercentage;
//   final double? rating;
//   final int? stock;
//   final List<String>? tags;
//   final String? brand;
//   final String? sku;
//   final String? thumbnail;
//   final List<String>? images;
//
//   Product({
//     required this.id,
//     this.title,
//     this.description,
//     this.category,
//     this.price,
//     this.discountPercentage,
//     this.rating,
//     this.stock,
//     this.tags,
//     this.brand,
//     this.sku,
//     this.thumbnail,
//     this.images,
//   });
//
//   factory Product.fromJson(Map<String, dynamic> json) {
//     return Product(
//       id: json['id'],
//       title: json['title'],
//       description: json['description'],
//       category: json['category'],
//       price: (json['price'] as num?)?.toDouble(),
//       discountPercentage: (json['discountPercentage'] as num?)?.toDouble(),
//       rating: (json['rating'] as num?)?.toDouble(),
//       stock: json['stock'],
//       tags: (json['tags'] as List?)?.map((e) => e.toString()).toList(),
//       brand: json['brand'],
//       sku: json['sku'],
//       thumbnail: json['thumbnail'],
//       images: (json['images'] as List?)?.map((e) => e.toString()).toList(),
//     );
//   }
// }
