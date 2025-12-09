import 'package:flutter/material.dart';

class PromoSection extends StatefulWidget {
  const PromoSection({super.key});

  @override
  State<PromoSection> createState() => _PromoSectionState();
}

class _PromoSectionState extends State<PromoSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _scrollController;
  late Animation<double> _scrollAnimation;
  final ScrollController _controller = ScrollController();

  final List<Map<String, dynamic>> promos = [
    {
      'title': 'Paket Hemat 2 Sepatu',
      'description': 'Cuci 2 sepatu hanya Rp 45.000',
      'color': const Color(0xFFFFE0B2),
      'icon': Icons.local_offer,
      'validUntil': '30 Des 2024'
    },
    {
      'title': 'Member Premium',
      'description': 'Diskon 20% untuk member',
      'color': const Color(0xFFC8E6C9),
      'icon': Icons.card_membership,
      'validUntil': '31 Des 2024'
    },
    {
      'title': 'Free Pickup',
      'description': 'Gratis antar jemput area Jakarta',
      'color': const Color(0xFFB3E5FC),
      'icon': Icons.delivery_dining,
      'validUntil': 'Selamanya'
    },
    {
      'title': 'New Member',
      'description': 'Diskon 15% pemesanan pertama',
      'color': const Color(0xFFE1BEE7),
      'icon': Icons.person_add,
      'validUntil': '31 Jan 2024'
    },
  ];

  @override
  void initState() {
    super.initState();
    _scrollController = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    )..repeat();

    _scrollAnimation =
        Tween<double>(begin: 0, end: -200).animate(_scrollController);

    _scrollController.addListener(() {
      if (_controller.hasClients) {
        _controller.jumpTo(_scrollAnimation.value.abs());
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            AnimatedBuilder(
              animation: _scrollController,
              builder: (context, child) {
                return Transform.rotate(
                  angle: _scrollController.value * 2 * 3.14159,
                  child: child,
                );
              },
              child:
                  const Icon(Icons.local_offer, color: Color(0xFFD32F2F), size: 24),
            ),
            const SizedBox(width: 8),
            const AnimatedDefaultTextStyle(
              duration: Duration(milliseconds: 500),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFFD32F2F),
              ),
              child: Text('Promo Spesial'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 160,
          child: AnimatedBuilder(
            animation: _scrollAnimation,
            builder: (context, child) {
              return ListView.builder(
                controller: _controller,
                scrollDirection: Axis.horizontal,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: promos.length * 2,
                itemBuilder: (context, index) {
                  final actualIndex = index % promos.length;
                  final promo = promos[actualIndex];
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 500),
                    margin: const EdgeInsets.only(right: 16),
                    width: 280,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          promo['color'],
                          promo['color'].withOpacity(0.7),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 600),
                            curve: Curves.elasticOut,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.9),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(promo['icon'],
                                size: 30, color: const Color(0xFFD32F2F)),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AnimatedDefaultTextStyle(
                                  duration: const Duration(milliseconds: 300),
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFFD32F2F),
                                  ),
                                  child: Text(promo['title']),
                                ),
                                const SizedBox(height: 4),
                                AnimatedDefaultTextStyle(
                                  duration: const Duration(milliseconds: 500),
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey[700],
                                  ),
                                  child: Text(promo['description']),
                                ),
                                const SizedBox(height: 8),
                                AnimatedOpacity(
                                  duration: const Duration(milliseconds: 700),
                                  opacity: 0.8,
                                  child: Text(
                                    'Berlaku hingga: ${promo['validUntil']}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
