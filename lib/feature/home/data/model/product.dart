import 'package:otlob/core/helpers/base64_image.dart';
import 'package:otlob/core/helpers/pharse_food_String_title.dart';
import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';

class Product {
  final int? id;
  final String? title;
  final String? authorName;
  final String? isbn;
  final String? synopsis;
  final String? owner;
  final String? createdByName;
  final String? cover;
  final double? rate;
  final bool? archived;
  final bool? shareable;

  const Product({
    this.id,
    this.title,
    this.authorName,
    this.isbn,
    this.synopsis,
    this.owner,
    this.createdByName,
    this.cover,
    this.rate,
    this.archived,
    this.shareable,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int?,
      title: json['title'] as String?,
      authorName: json['authorName'] as String?,
      isbn: json['isbn'] as String?,
      synopsis: json['synopsis'] as String?,
      owner: json['owner'] as String?,
      createdByName: json['createdByName'] as String?,
      cover: json['cover'] as String?,
      rate: (json['rate'] as num?)?.toDouble(),
      archived: json['archived'] as bool?,
      shareable: json['shareable'] as bool?,
    );
  }

  ProductEntitiy toEntity() {
    final parser = SynopsisParser(synopsis ?? '');

    return ProductEntitiy(
      productId: id??20,
      resturantName: owner ?? 'عم سمير',
      quntity: authorName ?? '5',
      foodImage: base64ToImage(cover),
      resturantLoge: 'resturantLoge',
      foodTitle: parser.foodTitle,
      foodDescretion: parser.foodTitle,
      resturantphoneNumber: parser.phoneNumber,
      resturantLocation: parser.location,
      resturantUrlLocation: '',
      foodprice: double.tryParse(parser.price ?? '150'),
      oldPrice: double.tryParse(parser.oldPrice ?? '150'),
      foodRating: rate,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'authorName': authorName,
      'isbn': isbn,
      'synopsis': synopsis,
      'owner': owner,
      'createdByName': createdByName,
      'cover': cover,
      'rate': rate,
      'archived': archived,
      'shareable': shareable,
    };
  }

  @override
  List<Object?> get props {
    return [
      id,
      title,
      authorName,
      isbn,
      synopsis,
      owner,
      createdByName,
      cover,
      rate,
      archived,
      shareable,
    ];
  }
}
