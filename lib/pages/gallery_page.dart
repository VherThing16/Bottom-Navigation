import 'package:carousel_slider/carousel_controller.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(GalleryPage());
}

class GalleryPage extends StatelessWidget {

  final List<String> imgList = [
    'https://koreajoongangdaily.joins.com/data/photo/2025/06/26/3c27229c-2c20-4434-85ba-3f626b36e0a8.jpg',
    'https://i.ytimg.com/vi/t9XQb2b_KtE/maxresdefault.jpg',
    'https://is1-ssl.mzstatic.com/image/thumb/Music221/v4/b3/a8/e2/b3a8e208-ebd1-831e-4d00-2bdddd99f54a/8809928955766_Cover.jpg/1200x630bf-60.jpg',
  ];

  final List<String> descriptionList = [

    'THIS IS FOR ',
    'TWICE FANDOM',
    'NEONBUSHIGE SARANGHAE  TUUUU WAAA ISSS SUUUU!!!!'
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