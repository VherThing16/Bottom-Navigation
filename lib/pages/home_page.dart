import 'package:carousel_slider/carousel_controller.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(HomePage());
}

class HomePage extends StatelessWidget {

  final List<String> imgList = [
    'https://koreajoongangdaily.joins.com/data/photo/2025/06/26/3c27229c-2c20-4434-85ba-3f626b36e0a8.jpg',
    'https://i.ytimg.com/vi/t9XQb2b_KtE/maxresdefault.jpg',
    'https://is1-ssl.mzstatic.com/image/thumb/Music221/v4/b3/a8/e2/b3a8e208-ebd1-831e-4d00-2bdddd99f54a/8809928955766_Cover.jpg/1200x630bf-60.jpg',
  ];

  final List<String> descriptionList = [

    'MISSION : To passionately support, celebrate, and uplift TWICE and other K-pop idols by spreading positivity, promoting their artistry, and uniting global fans through creative expression, respectful fandom culture, and unwavering loyalty.',
    'VISION :To build a worldwide community where love for TWICE and K-pop inspires unity, joy, and inspiration—empowering fans to connect across cultures, support their idols wholeheartedly, and grow together as a global ONCE family.',
    'CORE VALUES :Loyalty-We stand by TWICE and our fellow fans through every comeback, challenge, and celebration.\nRespect-We honor the personal lives, boundaries, and hard work of the idols we admire, and treat fellow fans with kindness.\nPositivity-We promote a healthy and uplifting fan culture that encourages love, not hate.\nUnity in Diversity-We embrace fans from all cultures, backgrounds, and languages—because music brings us together.\nCreativity-We express our love through art, fan projects, videos, edits, writing, and more—celebrating TWICE impact through our talents.\nSupport-We actively participate in streaming, voting, and promoting to help TWICE succeed and feel our love.\nGratitude-We recognize and appreciate the joy TWICE brings into our lives, and we give back through kindness and community efforts.'
  ];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
          appBar: AppBar(
              title: Text('My Projects'),
              backgroundColor: Colors.blue,
              centerTitle: true),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 8.0),
                child: Text(''
                    'Welcome To My Flutter Project',
                    textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87
                  ),
                ),
              ),

              Padding(padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  '',
                  style: TextStyle(fontSize: 18),
                ),
              ),

              Padding(padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: CarouselSlider(
                  options: CarouselOptions(
                    height: 500.0,
                    autoPlay: true,
                    enlargeCenterPage: true,
                  ),
                  items: imgList.asMap().entries.map((entry) {
                    final int index = entry.key;
                    final String imageUrl = entry.value;
                    final String description = descriptionList[index];
                    return Builder (
                        builder : (BuildContext context) {
                          return Container(
                            width: MediaQuery.of(context).size.width,
                            margin: const EdgeInsets.symmetric(horizontal: 5.0),
                            child: Column(
                              children: [
                                Expanded(child: Image.network(imageUrl,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.error),
                                ),
                                ),

                                Padding(
                                  padding: const EdgeInsets.only(top: 8.0, left: 8.0, right: 8.0),
                                  child: Text(
                                    description,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black54,
                                    ),
                                    textAlign: TextAlign.center,
                                    maxLines: 10,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),

                          );
                        }
                    );
                  }).toList(),
                ),
              ),
            ],
          )
      ),
    );
  }
}