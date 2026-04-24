class SynopsisParser {
  final String text;

  SynopsisParser(this.text);

  // وصف الااكل بياخد كل اللي قبل الرقم معادا اخر كلمتين
  String get foodTitle {
    final parts = text.split(' ');

    final phoneIndex = parts.indexWhere((p) => RegExp(r'01\d{9}').hasMatch(p));

    if (phoneIndex == -1) return '';

    // ناخد كل اللي قبل الرقم
    final beforePhone = parts.sublist(0, phoneIndex);

    // نشيل آخر كلمة أو كلمتين (غالبًا المكان)
    if (beforePhone.length <= 2) return beforePhone.join(' ');

    // نفترض المكان آخر كلمة واحدة (زي التجمع / المعادي)
    return beforePhone.sublist(0, beforePhone.length - 1).join(' ');
  }

 

  // take one location قبل الرقم
  String? get location {
    final parts = text.split(' ');

    final phoneIndex = parts.indexWhere((p) => RegExp(r'01\d{9}').hasMatch(p));

    if (phoneIndex == -1 || phoneIndex == 0) return null;

    // المكان = آخر كلمة قبل الرقم
    final locationPart = parts[phoneIndex - 1];

    return locationPart.replaceAll('_', ' ');
  }

  /// رقم الموبايل
  String? get phoneNumber {
    final reg = RegExp(r'01\d{9}');
    return reg.firstMatch(text)?.group(0);
  }

  /// السعر الحالي
  String? get price {
    final reg = RegExp(r'السعر\s*(\d+)');
    return reg.firstMatch(text)?.group(1);
  }

  /// السعر القديم
  String? get oldPrice {
    final reg = RegExp(r'بدلا من\s*(\d+)');
    return reg.firstMatch(text)?.group(1);
  }
}





/******************************** */



// بياخد اخر مدينين قبل الرقم 

// String? get location {
//   final parts = text.split(' ');

//   final phoneIndex = parts.indexWhere(
//     (p) => RegExp(r'01\d{9}').hasMatch(p),
//   );

//   if (phoneIndex <= 1) return null;

//   // ناخد آخر كلمتين قبل الرقم (أفضل للمدن)
//   final loc = parts.sublist(phoneIndex - 2, phoneIndex);

//   return loc.join(' ').replaceAll('_', ' ');
// }


 /// المكان (اللي بعد اسم الأكلة وقبل الرقم)
  // String? get location {
  //   final phoneIndex = text
  //       .split(' ')
  //       .indexWhere((p) => RegExp(r'^01\d{9}$').hasMatch(p));

  //   if (phoneIndex == -1) return null;

  //   final parts = text.split(' ');
  //   // المكان = بين foodTitle والرقم
  //   return parts.sublist(1, phoneIndex).join(' ').replaceAll('_', ' ');
  // }







  /// اسم الأكلة (أول جزء قبل المكان/الرقم)
  // String get foodTitle {
  //   final parts = text.split(' ');
  //   return parts.takeWhile((p) => !RegExp(r'^01\d{9}$').hasMatch(p)).first;
  // }

// String get foodTitle {
//   final parts = text.split(' ');

//   final phoneIndex = parts.indexWhere(
//     (p) => RegExp(r'01\d{9}').hasMatch(p),
//   );

//   if (phoneIndex <= 0) {
//     return text;
//   }

//   return parts.sublist(0, phoneIndex).join(' ');
// }


/************************** */






// class SynopsisParser {
//   final String text;

//   SynopsisParser(this.text);

//   /// اسم الأكلة
//   String get foodTitle {
//     return text.split('مطعم').first.trim();
//   }

//   /// اسم المطعم
//   String? get restaurantName {
//     final reg = RegExp(r'مطعم\s+([^\s]+)');
//     return reg.firstMatch(text)?.group(1)?.replaceAll('_', ' ');
//   }

//   /// المكان
//   String? get location {
//     final reg = RegExp(r'مطعم\s+[^\s]+\s+([^\s]+)');
//     return reg.firstMatch(text)?.group(1)?.replaceAll('_', ' ');
//   }

//   /// رقم الموبايل
//   String? get phoneNumber {
//     final reg = RegExp(r'01\d{9}');
//     return reg.firstMatch(text)?.group(0);
//   }

//   /// السعر الحالي
//   String? get price {
//     final reg = RegExp(r'السعر\s*(\d+)');
//     return reg.firstMatch(text)?.group(1);
//   }

//   /// السعر القديم
//   String? get oldPrice {
//     final reg = RegExp(r'بدلا من\s*(\d+)');
//     return reg.firstMatch(text)?.group(1);
//   }
// }

// class SynopsisParser {
//   final String text;

//   SynopsisParser(this.text);

//   String? get foodTitle {
//     return text.split('مطعم').first.trim();
//   }

//   String? get restaurantName {
//     final reg = RegExp(r'مطعم\s+(\S+)');
//     return reg.firstMatch(text)?.group(1);
//   }

//   String? get location {
//     final reg = RegExp(r'مطعم\s+\S+\s+(\S+)');
//     return reg.firstMatch(text)?.group(1);
//   }

//   String? get price {
//     final reg = RegExp(r'(\d+)\s*ج');
//     return reg.firstMatch(text)?.group(1);
//   }

//   String? get oldPrice {
//     final reg = RegExp(r'بدلا من\s*(\d+)');
//     return reg.firstMatch(text)?.group(1);
//   }

//   String? get phoneNumber {
//     final reg = RegExp(r'01\d+');
//     return reg.firstMatch(text)?.group(0);
//   }
// }
