import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/latihan/favorite_button.dart';
import 'package:flutter_application_1/latihan/tourism_place.dart';

class DetailPage extends StatelessWidget {
final TourismPlace place;

  const DetailPage({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(   // <-- Tambahkan ini
          child: Column(
            children: [
              // Gambar utama
              Stack(
                children: [
                  Image.asset(place.imageAsset),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.grey,
                        child: IconButton(onPressed: () {
                          Navigator.of(context).pop();
                        },
                        icon: Icon(Icons.arrow_back, color: Colors.white,)
                        ),
                      ),

                      FavoriteButton(),
                    ],
                  )
                  ]
                ),

              // Judul
              Container(
                padding: const EdgeInsets.all(10),
                child: Text(
                  place.name,
                  style: TextStyle(fontSize: 30),
                  textAlign: TextAlign.center,
                ),
              ),

              // Informasi
              Container(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [Icon(Icons.date_range), Text(place.openDays)],
                    ),
                    Column(
                      children: [Icon(Icons.watch), Text(place.openTime)],
                    ),
                    Column(
                      children: [Icon(Icons.monetization_on), Text(place.ticketPrice)],
                    ),
                  ],
                ),
              ),

              // Deskripsi
              Container(
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                child: Text(
                  place.description,
                  textAlign: TextAlign.center,
                ),
              ),

              // Scroll horizontal gambar tambahan
              SizedBox(
                height: 150,
                child: ScrollConfiguration(
                  behavior: ScrollConfiguration.of(context).copyWith(
                    dragDevices: {
                      PointerDeviceKind.touch,
                      PointerDeviceKind.mouse,
                      PointerDeviceKind.stylus,
                    },
                  ),
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                  children: place.imageUrls.map((url) {
                    return Padding(
                      padding: const EdgeInsets.all(4),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.network(url),
                      ),
                      );
                  }).toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
