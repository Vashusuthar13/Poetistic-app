class Poet {
  final String name;
  final String imageUrl;
  final String lang;
  Poet({required this.name, required this.imageUrl, required this.lang});
}

class Poetry {
  final String text;
  final String poet;
  final String imageUrl;
  final int likes;
  final bool isGift;
  Poetry({
    required this.text,
    required this.poet,
    required this.imageUrl,
    required this.likes,
    this.isGift = false,
  });
}

class MoodCategory {
  final String nameHindi;
  final String nameEnglish;
  final String imageUrl;
  final String poem;
  MoodCategory({
    required this.nameHindi,
    required this.nameEnglish,
    required this.imageUrl,
    required this.poem,
  });
}

class GenreCategory {
  final String title;
  final String count;
  final String imageUrl;
  GenreCategory({required this.title, required this.count, required this.imageUrl});
}

class AudioTrack {
  final String title;
  final String artist;
  final String duration;
  final String imageUrl;
  AudioTrack({
    required this.title,
    required this.artist,
    required this.duration,
    required this.imageUrl,
  });
}

class ShopItem {
  final String name;
  final String detail;
  final String imageUrl;
  final String price;
  ShopItem({
    required this.name,
    required this.detail,
    required this.imageUrl,
    required this.price,
  });
}