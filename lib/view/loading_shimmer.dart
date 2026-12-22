import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class LoadingShimmer extends StatefulWidget {
  const LoadingShimmer({super.key});

  @override
  State<LoadingShimmer> createState() => _LoadingShimmerState();
}

class _LoadingShimmerState extends State<LoadingShimmer> {
  String name = "sandis";
  late int age;

  @override
  void initState() {
    // TODO: implement initState
    age = 15;
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          children: [
            Container(height: 12,  color: Colors.white),
            const SizedBox(height: 16),
            Container(height: 12,  color: Colors.white),
            const SizedBox(height: 8),
            Container(height: 12,  color: Colors.white),
            Container(height: 12,  color: Colors.white),
            const SizedBox(height: 8),
            Container(height: 12,  color: Colors.white),
            Container(height: 12,  color: Colors.white),
            const SizedBox(height: 8),
            Container(height: 12,  color: Colors.white),
            Container(height: 12,  color: Colors.white),
            const SizedBox(height: 8),
            Container(height: 12,  color: Colors.white),
          ],
        ),
      ),
    );
  }
}
