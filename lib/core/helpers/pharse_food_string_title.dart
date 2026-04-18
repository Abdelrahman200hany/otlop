class SynopsisParser {
  final String text;

  SynopsisParser(this.text);

  String? get foodTitle {
    return text.split('مطعم').first.trim();
  }

  String? get restaurantName {
    final reg = RegExp(r'مطعم\s+(\S+)');
    return reg.firstMatch(text)?.group(1);
  }

  String? get location {
    final reg = RegExp(r'مطعم\s+\S+\s+(\S+)');
    return reg.firstMatch(text)?.group(1);
  }

  String? get price {
    final reg = RegExp(r'(\d+)\s*ج');
    return reg.firstMatch(text)?.group(1);
  }

  String? get oldPrice {
    final reg = RegExp(r'بدلا من\s*(\d+)');
    return reg.firstMatch(text)?.group(1);
  }

  String? get phoneNumber {
    final reg = RegExp(r'01\d+');
    return reg.firstMatch(text)?.group(0);
  }
}
