import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List fruits = [
    "apple",
    "mango",
    "grapes",
    "apple",
    "mango",
    "grapes",
    "apple",
    "mango",
    "grapes",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          SizedBox(
            height: 100,
            width: double.infinity,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: fruits.length,
              shrinkWrap: true,
              physics: ScrollPhysics(),
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 12.0),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child: Image.asset(
                          "assets/images/apple.png",
                          height: 70,
                          width: 70,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Text(fruits[index]),
                    ],
                  ),
                );
              },
            ),
          ),
          //newsfeed
          ListView.builder(
            shrinkWrap: true,
            physics: ScrollPhysics(),
            itemCount: fruits.length,
            itemBuilder: (context, index) {
              return Column(
                children: [
                  ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: Image.asset(
                        "assets/images/apple.png",
                        height: 50,
                        width: 50,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      fruits[index],
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      "This is subtitle",
                      style: TextStyle(color: Colors.grey),
                    ),
                    trailing: Icon(Icons.more_horiz_sharp),
                  ),
                  SizedBox(
                    height: 300,
                    width: double.infinity,
                    child: PageView(
                      children: [
                        Image.asset("assets/images/apple.png"),
                        Image.asset("assets/images/apple.png"),
                        Image.asset("assets/images/apple.png"),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
