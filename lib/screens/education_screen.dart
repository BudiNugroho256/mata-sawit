import 'package:flutter/material.dart';
import '../components/app_top_bar.dart';

class EducationScreen extends StatelessWidget {
  const EducationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFAF7F0),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 12,
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// TOP BAR
              const AppTopBar(),

              const SizedBox(height: 28),

              /// BADGE
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),

                  decoration: BoxDecoration(
                    color: const Color(0xffDDEFD8),
                    borderRadius: BorderRadius.circular(30),
                  ),

                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.menu_book_rounded,
                        size: 18,
                        color: Color(0xff2E7D32),
                      ),

                      SizedBox(width: 6),

                      Text(
                        'Panduan',
                        style: TextStyle(
                          color: Color(0xff2E7D32),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 28),

              /// TITLE
              Center(
                child: RichText(
                  textAlign: TextAlign.center,

                  text: const TextSpan(
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'serif',
                    ),

                    children: [
                      TextSpan(
                        text: 'Tingkat ',
                        style: TextStyle(
                          color: Colors.black,
                        ),
                      ),

                      TextSpan(
                        text: 'Kematangan',
                        style: TextStyle(
                          color: Color(0xffD97706),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              const Center(
                child: Text(
                  'Pelajari karakteristik buah sawit',
                  style: TextStyle(
                    color: Colors.black54,
                    fontSize: 16,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              /// MENTAH
              buildMaturityCard(
                icon: Icons.info_outline,
                iconColor: Color(0xff2E7D32),
                badgeColor: Color(0xff2E7D32),
                badgeText: 'Mentah',
                title:
                    'Buah dalam tahap awal perkembangan,\nbelum siap dipanen.',
                tags: [
                  'Warna hitam/ungu gelap',
                  'Brondolan belum lepas',
                  'Kulit buah keras',
                  'Minyak <15%',
                ],
                footer: 'Tunggu 2-4 minggu',
                footerColor: Color(0xff2E7D32),
              ),

              const SizedBox(height: 18),

              /// SETENGAH MATANG
              buildMaturityCard(
                icon: Icons.access_time_rounded,
                iconColor: Color(0xffD97706),
                badgeColor: Color(0xffF59E0B),
                badgeText: 'Setengah Matang',
                title:
                    'Buah dalam tahap transisi menuju\nkematangan optimal.',
                tags: [
                  'Warna merah-orange',
                  '1-10 brondolan lepas',
                  'Kulit mulai lunak',
                  'Minyak 15-25%',
                ],
                footer: 'Pantau 3-7 hari',
                footerColor: Color(0xff2E7D32),
              ),

              const SizedBox(height: 18),

              /// MATANG
              buildMaturityCard(
                icon: Icons.check_circle_outline,
                iconColor: Color(0xffC2410C),
                badgeColor: Color(0xffC2410C),
                badgeText: 'Matang',
                title:
                    'Kondisi optimal untuk dipanen dengan\nkandungan minyak maksimal.',
                tags: [
                  'Warna orange terang',
                  '>10 brondolan lepas',
                  'Kulit buah lunak',
                  'Minyak 25-30%',
                ],
                footer: 'Panen dalam 1-2 hari',
                footerColor: Color(0xff2E7D32),
              ),

              const SizedBox(height: 30),

              /// TIPS TITLE
              const Row(
                children: [
                  Icon(
                    Icons.lightbulb_outline,
                    color: Color(0xffD97706),
                  ),

                  SizedBox(width: 8),

                  Text(
                    'Tips Panen',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'serif',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// TIPS GRID
              Row(
                children: [
                  Expanded(
                    child: buildTipCard(
                      icon: Icons.access_time_rounded,
                      title: 'Waktu Terbaik',
                      subtitle: 'Panen pagi hari (06:00-10:00)',
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: buildTipCard(
                      icon: Icons.eco_outlined,
                      title: 'Brondolan Ideal',
                      subtitle: '5-10 brondolan per tandan',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: buildTipCard(
                      icon: Icons.lightbulb_outline,
                      title: 'Pasca Panen',
                      subtitle: 'Kirim ke pabrik < 24 jam',
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: buildTipCard(
                      icon: Icons.info_outline,
                      title: 'Rotasi Panen',
                      subtitle: 'Setiap 7-10 hari',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 26),

              /// STANDARD QUALITY
              Container(
                width: double.infinity,

                padding: const EdgeInsets.all(24),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 8,
                    ),
                  ],
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: Color(0xff2E7D32),
                        ),

                        SizedBox(width: 8),

                        Expanded(
                          child: Text(
                            'Standar Kualitas',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'serif',
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 28),

                    Row(
                      children: [

                        Expanded(
                          child: buildQualityItem(
                            title: '5-10',
                            subtitle: 'Brondolan ideal',
                            color: const Color(0xff2E7D32),
                          ),
                        ),

                        const SizedBox(width: 8),

                        Expanded(
                          child: buildQualityItem(
                            title: '25-30%',
                            subtitle: 'Minyak optimal',
                            color: const Color(0xffD97706),
                          ),
                        ),

                        const SizedBox(width: 8),

                        Expanded(
                          child: buildQualityItem(
                            title: '<24J',
                            subtitle: 'Ke pabrik',
                            color: const Color(0xffC2410C),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildMaturityCard({
    required IconData icon,
    required Color iconColor,
    required Color badgeColor,
    required String badgeText,
    required String title,
    required List<String> tags,
    required String footer,
    required Color footerColor,
  }) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            children: [

              Container(
                width: 42,
                height: 42,

                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),

                child: Icon(
                  icon,
                  color: iconColor,
                ),
              ),

              const SizedBox(width: 12),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),

                decoration: BoxDecoration(
                  color: badgeColor,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Text(
                  badgeText,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 14),

          Wrap(
            spacing: 8,
            runSpacing: 8,

            children: tags.map((tag) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),

                decoration: BoxDecoration(
                  color: const Color(0xffF3E8D7),
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Text(
                  tag,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black87,
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              Icon(
                Icons.eco_outlined,
                size: 16,
                color: footerColor,
              ),

              const SizedBox(width: 6),

              Text(
                footer,
                style: TextStyle(
                  color: footerColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildTipCard({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Container(
            width: 42,
            height: 42,

            decoration: BoxDecoration(
              color: const Color(0xffDDEFD8),
              borderRadius: BorderRadius.circular(12),
            ),

            child: Icon(
              icon,
              color: const Color(0xff2E7D32),
            ),
          ),

          const SizedBox(height: 16),

          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              fontFamily: 'serif',
            ),
          ),

          const SizedBox(height: 8),

          Text(
            subtitle,
            style: const TextStyle(
              color: Colors.black54,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildQualityItem({
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Column(
      children: [

        Text(
          title,
          textAlign: TextAlign.center,

          style: TextStyle(
            color: color,
            fontSize: 16,
            fontWeight: FontWeight.bold,
            fontFamily: 'serif',
          ),
        ),

        const SizedBox(height: 8),

        Text(
          subtitle,
          textAlign: TextAlign.center,

          style: const TextStyle(
            color: Colors.black54,
            fontSize: 10,
          ),
        ),
      ],
    );
  }
}