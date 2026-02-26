// my first project in Flutter 2 - El-Diwan App 😍

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(useMaterial3: true),
      home: Eldiwan(),
    );
  }
}

class Eldiwan extends StatefulWidget {
  const Eldiwan({super.key});

  @override
  State<Eldiwan> createState() => _EldiwanState();
}

class _EldiwanState extends State<Eldiwan> {
  List poem = [
    {
      'poemTitle': ' ياسمين التي من حلب',
      'author': 'تميم البرغوثي',
      'line1': 'لِعَيْنَيْكِ سَامَحْتُ هَذَا الزَّمَانَ',
      'line2': 'وَكُنْتُ عَلَيْهِ طَوِيلَ العَتَبْ',
      'line3': 'جمالٌ يُبطِّئ مرّ الرياح',
      'line4': 'ويرجعُ بالنهْرِ قبلَ المصبْ',
    },
    {
      'poemTitle': ' وللحرية الحمراء باب',
      'author': 'أحمد شوقي',
      'line1': 'وَلِلحُرِّيَّةِ الحَمراءِ بابٌ',
      'line2': 'بِكُلِّ يَدٍ مُضَرَّجَةٍ يُدَقُّ',
      'line3': 'جَزاكُمْ ذو الجَلالِ بَني دِمَشقٍ',
      'line4': 'وَعِزُّ الشَرقِ أَوَّلُهُ دِمَشقُ',
    },
    {
      'poemTitle': 'لا شيء يعجبني',
      'author': 'محمود درويش',
      'line1': '"لا شيءَ يُعْجبُني"',
      'line2': 'يقول مسافرٌ في الباصِ – لا الراديو',
      'line3': 'ولا صُحُفُ الصباح, ولا القلاعُ على التلال',
      'line4': '',
    },

    {
      'poemTitle': 'سجل أنا عربي',
      'author': 'محمود درويش',
      'line1': 'سَجِّلْ أَنِّي عَرَبِيٌّ',
      'line2': 'وَأَنَّ الحَجَرَ يَشْهَدُ أَنِّي عَرَبِيٌّ',
      'line3': 'وَأَنَّ اللُّغَةَ تَشْهَدُ أَنِّي عَرَبِيٌّ',
      'line4': 'وَأَنَّ التُّرَابَ يَشْهَدُ أَنِّي عَرَبِيٌّ',
    },
  ];
  int indexPoem = 0;

  void changeIndexPoem(String direction) {
    switch (direction) {
      case "right":
        setState(() {
          indexPoem == (poem.length - 1)
              ? indexPoem = (poem.length - 1)
              : indexPoem++;
        });
        break;
      case "left":
        setState(() {
          indexPoem == 0 ? indexPoem = 0 : indexPoem--;
        });
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {},
          tooltip: 'قائمة',
        ),
        toolbarHeight: 72,
        elevation: 4,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.brown.shade800, Colors.brown.shade400],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(20),
            ),
          ),
        ),
        title: Align(
          alignment: Alignment.centerRight,
          child: SvgPicture.asset(
            "assets/images/logo.svg",
            height: 36,
            width: 36,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(left: 12, right: 8),
            child: CircleAvatar(
              backgroundColor: Colors.white24,
              child: const Icon(Icons.search, color: Colors.white),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 18,
                ),
                margin: const EdgeInsets.only(top: 6),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.brown.shade700, Colors.brown.shade500],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.brown.shade200.withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            poem[indexPoem]['poemTitle'],
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              fontFamily: "Amiri",
                            ),
                            textAlign: TextAlign.right,
                            textDirection: TextDirection.rtl,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '${poem[indexPoem]['author']}',
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                  fontFamily: "Amiri",
                                ),
                                textDirection: TextDirection.rtl,
                              ),
                              const SizedBox(width: 6),
                              const Text(
                                '•',
                                style: TextStyle(color: Colors.white70),
                              ),
                              const SizedBox(width: 6),
                              const Text(
                                'قصيدة',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontFamily: "Amiri",
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    // logo
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        shape: BoxShape.circle,
                      ),
                      child: SvgPicture.asset(
                        "assets/images/logo.svg",
                        height: 44,
                        width: 44,
                      ),
                    ),
                  ],
                ),
              ),

              // Poem card
              Card(
                margin: const EdgeInsets.only(top: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 22,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        poem[indexPoem]['line1'],
                        style: const TextStyle(
                          fontSize: 22,
                          fontFamily: "Amiri",
                          fontWeight: FontWeight.w700,
                        ),
                        textAlign: TextAlign.right,
                        textDirection: TextDirection.rtl,
                      ),
                      const SizedBox(height: 14),
                      Text(
                        poem[indexPoem]['line2'],
                        style: const TextStyle(
                          fontSize: 20,
                          fontFamily: "Amiri",
                        ),
                        textAlign: TextAlign.right,
                        textDirection: TextDirection.rtl,
                      ),
                      const SizedBox(height: 14),
                      Text(
                        poem[indexPoem]['line3'],
                        style: const TextStyle(
                          fontSize: 20,
                          fontFamily: "Amiri",
                        ),
                        textAlign: TextAlign.right,
                        textDirection: TextDirection.rtl,
                      ),
                      const SizedBox(height: 14),
                      Text(
                        poem[indexPoem]['line4'],
                        style: const TextStyle(
                          fontSize: 20,
                          fontFamily: "Amiri",
                        ),
                        textAlign: TextAlign.right,
                        textDirection: TextDirection.rtl,
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.brown.shade600,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 110,
                                vertical: 12,
                              ),
                            ),
                            child: const Text(
                              "أكمل القراءة",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontFamily: "Amiri",
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 12, right: 8),
                            child: CircleAvatar(
                              backgroundColor: Colors.brown.shade600,
                              child: const Icon(
                                Icons.favorite,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Navigation controls
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => changeIndexPoem("left"),
                    icon: const Icon(Icons.chevron_left),
                    label: const Text(
                      'السابق',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.brown.shade600,
                      iconColor: Colors.white,
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => changeIndexPoem("right"),
                    icon: const Icon(Icons.chevron_right),
                    label: const Text(
                      'التالي',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.brown.shade600,
                      iconColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
