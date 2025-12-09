class AppConstants {
  static const String appName = 'Shining Clean';
  static const String appTagline = 'Performance Experiments';

  static const List<Map<String, dynamic>> services = [
    {
      'title': 'Cuci Biasa',
      'price': 'Rp 25.000',
      'icon': 'clean_hands',
      'description': 'Pembersihan dasar dan pengeringan standar',
      'color': 0xFFFFCDD2,
      'time': '1-2 Hari',
      'features': ['Pembersihan luar', 'Pengeringan alami', 'Pengharum']
    },
    {
      'title': 'Cuci Express',
      'price': 'Rp 40.000',
      'icon': 'flash_on',
      'description': 'Selesai dalam 3 jam, hasil maksimal',
      'color': 0xFFF8BBD0,
      'time': '3-6 Jam',
      'features': ['Pembersihan cepat', 'Pengeringan khusus', 'Protection spray']
    },
    {
      'title': 'Cuci Premium',
      'price': 'Rp 60.000',
      'icon': 'workspace_premium',
      'description': 'Perawatan lengkap + protection spray',
      'color': 0xFFF48FB1,
      'time': '1 Hari',
      'features': ['Deep cleaning', 'Waterproofing', 'UV protection', 'Aroma therapy']
    },
  ];

  static const List<Map<String, dynamic>> promos = [
    {
      'title': 'Paket Hemat 2 Sepatu',
      'description': 'Cuci 2 sepatu hanya Rp 45.000',
      'color': 0xFFFFE0B2,
      'icon': 'local_offer',
      'validUntil': '30 Des 2024'
    },
    {
      'title': 'Member Premium',
      'description': 'Diskon 20% untuk member',
      'color': 0xFFC8E6C9,
      'icon': 'card_membership',
      'validUntil': '31 Des 2024'
    },
    {
      'title': 'Free Pickup',
      'description': 'Gratis antar jemput area Jakarta',
      'color': 0xFFB3E5FC,
      'icon': 'delivery_dining',
      'validUntil': 'Selamanya'
    },
    {
      'title': 'New Member',
      'description': 'Diskon 15% pemesanan pertama',
      'color': 0xFFE1BEE7,
      'icon': 'person_add',
      'validUntil': '31 Jan 2024'
    },
  ];
}