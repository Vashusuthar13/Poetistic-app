import 'package:poetistic/models/mock_models.dart';

class MockData {
  static final List<Poet> poets = [
    Poet(name: 'Jaun Elia', imageUrl: 'https://i.pravatar.cc/100?img=11', lang: 'ur'),
    Poet(name: 'Ahmad Faraz', imageUrl: 'https://i.pravatar.cc/100?img=12', lang: 'ur'),
    Poet(name: 'Tanoj Dadh...', imageUrl: 'https://i.pravatar.cc/100?img=13', lang: 'hi'),
    Poet(name: 'Ali Zaryoun', imageUrl: 'https://i.pravatar.cc/100?img=14', lang: 'ur'),
    Poet(name: 'Mohsin Naqvi', imageUrl: 'https://i.pravatar.cc/100?img=15', lang: 'ur'),
    Poet(name: 'Gulzar', imageUrl: 'https://i.pravatar.cc/100?img=16', lang: 'hi'),
  ];

  static final List<Poetry> topPoetry = [
    Poetry(
      text: 'दिल लगाओ तो लगाओ दिल से दिल\nदिल-लगी ही दिल-लगी अच्छी नहीं',
      poet: 'Hafeez Jalandhari',
      imageUrl: 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400&q=80',
      likes: 34,
      isGift: true,
    ),
    Poetry(
      text: 'मोहब्बत करने वाले कम न होंगे\nतेरी महफ़िल में लेकिन हम न होंगे',
      poet: 'Ahmad Faraz',
      imageUrl: 'https://images.unsplash.com/photo-1470252649378-9c29740c9fa8?w=400&q=80',
      likes: 25,
      isGift: false,
    ),
    Poetry(
      text: 'ये इश्क़ नहीं आसान बस इतना समझ लीजे\nएक आग का दरिया है और डूब के जाना है',
      poet: 'Jaun Elia',
      imageUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&q=80',
      likes: 42,
      isGift: true,
    ),
    Poetry(
      text: 'कभी किसी को मुकम्मल जहाँ नहीं मिलता\nकहीं ज़मीन तो कहीं आसमाँ नहीं मिलता',
      poet: 'Nida Fazli',
      imageUrl: 'https://images.unsplash.com/photo-1500534314209-a25ddb2bd429?w=400&q=80',
      likes: 56,
      isGift: false,
    ),
    Poetry(
      text: 'तुम इतना जो मुस्कुरा रहे हो\nक्या ग़म है जिसको छुपा रहे हो',
      poet: 'Kaifi Azmi',
      imageUrl: 'https://images.unsplash.com/photo-1472214103451-9374bd1c798e?w=400&q=80',
      likes: 31,
      isGift: true,
    ),
  ];

  static final List<MoodCategory> moods = [
    MoodCategory(
      nameHindi: 'लव',
      nameEnglish: 'love',
      imageUrl: 'https://images.unsplash.com/photo-1518199266791-5375a83190b7?w=400&q=80',
      poem: 'तू किसी और ही दुनिया में मिली थी मुझ से\nतू किसी और ही मौसम की महक लाई थी',
    ),
    MoodCategory(
      nameHindi: 'ज़िंदगी',
      nameEnglish: 'life',
      imageUrl: 'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?w=400&q=80',
      poem: 'क्यूँ दरे ज़िन्दगी में क्या होगा\nकुछ न होगा तो तजरबा होगा',
    ),
    MoodCategory(
      nameHindi: 'सैड',
      nameEnglish: 'sad',
      imageUrl: 'https://images.unsplash.com/photo-1516585427167-9f4af9627e6c?w=400&q=80',
      poem: 'मैं ने उस से प्यार किया है मिल्कियत का दावा नहीं\nवो जिस के भी साथ है मैं उस को भी अपना मानता हूँ',
    ),
    MoodCategory(
      nameHindi: 'मोटिवेशनल',
      nameEnglish: 'motivational',
      imageUrl: 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400&q=80',
      poem: 'मत पूछ कि क्या हाल है मेरा तेरे पीछे\nतू देख कि क्या रंग है तेरा, मेरे आगे',
    ),
  ];

  static final List<GenreCategory> genres = [
    GenreCategory(title: 'Sher', count: '71k', imageUrl: 'https://i.pravatar.cc/150?img=51'),
    GenreCategory(title: 'Ghazal', count: '56k', imageUrl: 'https://i.pravatar.cc/150?img=52'),
    GenreCategory(title: 'Nazm', count: '6k', imageUrl: 'https://i.pravatar.cc/150?img=53'),
  ];

  static final AudioTrack audio = AudioTrack(
    title: 'kisi KHvaahish ke mar ja...',
    artist: 'Saurabh M...',
    duration: '2:43',
    imageUrl: 'https://i.pravatar.cc/100?img=33',
  );

  static final List<ShopItem> shopItems = [
    ShopItem(
      name: 'Shayari Bookmarks',
      detail: '10pcs',
      imageUrl: 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=200&q=80',
      price: '₹199',
    ),
    ShopItem(
      name: 'Poetry Journal',
      detail: 'Hardcover',
      imageUrl: 'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=200&q=80',
      price: '₹349',
    ),
  ];

  static final List<Map<String, String>> menuItems = [
    {'title': 'Poetry Events', 'icon': 'events'},
    {'title': 'Listen Shayari', 'icon': 'listen'},
    {'title': 'Shayari Moods', 'icon': 'moods'},
    {'title': 'Writers', 'icon': 'writers'},
    {'title': 'Leaderboard', 'icon': 'leaderboard'},
    {'title': 'Blog', 'icon': 'blog'},
    {'title': 'Search', 'icon': 'search'},
    {'title': 'Shayari On Whatsapp', 'icon': 'whatsapp'},
    {'title': 'Help & Support', 'icon': 'help'},
  ];
}