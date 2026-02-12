import 'dart:ui';
import './info.dart';
import 'package:flutter/material.dart';
import './info2.dart';

class scree1 extends StatefulWidget {
  const scree1({super.key});

  @override
  State<scree1> createState() => _scree1State();
}

class _scree1State extends State<scree1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Weather App"),

        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              print("refresh");
            },
            icon: Icon(Icons.refresh),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 40),
            Container(
              height: 200,
              width: 400,
              child: Card(
                elevation: 10,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          Text(
                            "306.05 °F",
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 20),
                          Icon(Icons.cloud, size: 32),
                          SizedBox(height: 20),
                          Text(
                            "Rain",
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Text(
                  "Weather Forecast",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(width: 169),
                IconButton(
                  onPressed: () {
                    print("move");
                  },
                  icon: Icon(Icons.arrow_forward),
                ),
              ],
            ),
            SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  details(value: '209°F', place: "Gujarat"),
                  details(value: '405°F', place: "Goa"),
                  details(value: '504°F', place: "UP"),
                  details(value: '203°F', place: "Karnataka"),
                  details(value: '201°F', place: "MP"),
                  details(value: '406°F', place: "Kerla"),
                  details(value: '201°F', place: "JK"),
                  details(value: '705°F', place: "Delhi"),
                  details(value: '304°F', place: "AP"),
                  details(value: '404°F', place: "NL"),
                  details(value: "202°F", place: "WB"),
                ],
              ),
            ),
            SizedBox(height: 10),
            Text(
              "Additional Information",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(width: 100),

            SizedBox(height: 20),

            Row(
              children: [
                info2(value: "7.5", info: "Wind Speed", icondata: Icons.air),
                SizedBox(width: 5),
                info2(
                  value: "234",
                  info: "Humidity",
                  icondata: Icons.water_drop,
                ),
                SizedBox(width: 5),
                info2(
                  value: "1006",
                  info: "Pressure",
                  icondata: Icons.beach_access,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
