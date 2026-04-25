import 'dart:convert';
import 'dart:typed_data';

Uint8List? base64ToImage(String? base64String) {
  if (base64String == null || base64String.isEmpty) return null;

  try {
    final cleaned = base64String.contains(',')
        ? base64String.split(',').last
        : base64String;

    return base64Decode(cleaned);
  } catch (e) {
    return null;
  }
}