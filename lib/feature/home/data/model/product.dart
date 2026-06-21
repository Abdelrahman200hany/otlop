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
      productId: id ?? 20,
      resturantName: owner ?? 'عم سمير',
      quntity: authorName ?? '5',
      foodImage: base64ToImage(cover),
      resturantLoge: 'resturantLoge',
      foodTitle: parser.foodTitle,
      foodDescretion: parser.foodTitle,
      resturantphoneNumber: parser.phoneNumber,
      resturantLocation: parser.location,
      resturantUrlLocation:
          'https://www.google.com/maps/place/%D9%85%D8%B7%D8%B9%D9%85+%D8%A7%D9%84%D8%B3%D8%AF%D8%A9+%D9%84%D9%84%D9%85%D9%86%D8%AF%D9%8A+%D9%88%D8%A7%D9%84%D9%85%D8%B8%D8%A8%D9%8A%E2%80%AD/@30.0525411,31.1993353,16z/data=!3m1!4b1!4m6!3m5!1s0x145841e1dfc52771:0xbb2e7aef71bad970!8m2!3d30.0525411!4d31.1993353!16s%2Fg%2F11kblwtd8y?entry=ttu&g_ep=EgoyMDI2MDYxNi4wIKXMDSoASAFQAw%3D%3D',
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
