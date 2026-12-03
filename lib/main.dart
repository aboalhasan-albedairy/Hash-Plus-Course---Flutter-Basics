import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:project_1/pages/home_page.dart';
import 'package:project_1/pages/profile_page.dart';
import 'package:project_1/pages/settings_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Directionality(textDirection: TextDirection.rtl, child: MainPage()),
      routes: {
        "HomePage": (context) => HomePage(),
        "ProfilePage": (context) => ProfilePage(),
        "SettingsPage": (context) => SettingsPage(),
      },
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff8f0dc),
      appBar: AppBar(
        foregroundColor: Color(0xfff8f0dc),
        backgroundColor: Color(0xff4a3b36),
        centerTitle: true,
        title: Text("مانجاتي"),
      ),

      body: Center(
        child: CarouselSlider(
          items: [
            Image.asset("assets/Manga/1.png", height: 200),
            Image.asset("assets/Manga/2.png", height: 200),
            Image.asset("assets/Manga/3.png", height: 200),
            Image.asset("assets/Manga/4.png", height: 200),
            Image.asset("assets/Manga/5.png", height: 200),
            Image.asset("assets/Manga/6.png", height: 200),
            Image.asset("assets/Manga/7.png", height: 200),
          ],
          options: CarouselOptions(
            height: 500,
            aspectRatio: 16 / 9,
            pageSnapping: true,
            padEnds: true,
            viewportFraction: 0.8,
            initialPage: 0,
            enableInfiniteScroll: true,
            reverse: false,
            autoPlay: true,
            autoPlayInterval: Duration(seconds: 3),
            autoPlayAnimationDuration: Duration(milliseconds: 1500),
            autoPlayCurve: Curves.fastOutSlowIn,
            enlargeCenterPage: true,
            enlargeFactor: 0.3,
            onPageChanged: (index, reason) {},
            scrollDirection: Axis.horizontal,
          ),
        ),
      ),
    );
  }
}
