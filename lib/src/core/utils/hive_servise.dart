import 'package:flutter/foundation.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

/// Yoqtirilgan iqtiboslarni lokal saqlash uchun xizmat.
class HiveService {
  static late Box<Map> likeBox;
  static const String boxName = 'liked';

  static Future<void> init() async {
    await Hive.initFlutter();
    likeBox = await Hive.openBox<Map>(boxName);
  }

  static ValueListenable<Box<Map>> listenable() => likeBox.listenable();

  static List<Map> getLikedQuotes() => likeBox.values.toList();

  static bool isLiked(String id) =>
      likeBox.values.any((quote) => '${quote['id']}' == id);

  static Future<void> addLiked(Map<String, dynamic> quote) async {
    if (isLiked('${quote['id']}')) return;
    await likeBox.add(quote);
  }

  static Future<void> removeLiked(String id) async {
    final key = likeBox.keys.firstWhere(
      (k) => '${likeBox.get(k)?['id']}' == id,
      orElse: () => null,
    );
    if (key != null) await likeBox.delete(key);
  }
}
