import 'package:ai39d/viewmodel/product_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CardScreen extends StatefulWidget {
  const CardScreen({super.key});

  @override
  State<CardScreen> createState() => _CardScreenState();
}

class _CardScreenState extends State<CardScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductViewModel>().getAllProduct();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProductViewModel>();
    return Scaffold(
      backgroundColor: Colors.green,
      appBar: AppBar(backgroundColor: Colors.transparent),
      // body: Padding(
      //   padding: const EdgeInsets.symmetric(horizontal: 10),
      //   child: Column(
      //     mainAxisAlignment: MainAxisAlignment.start,
      //     crossAxisAlignment: CrossAxisAlignment.start,
      //     children: [
      //       Text("Card", style: TextStyle(fontSize: 24, color: Colors.white)),
      //       Text(
      //         "Simple and easy to use app",
      //         style: TextStyle(color: Colors.black),
      //       ),
      //       SizedBox(height: 50),
      //       Row(
      //         children: [
      //           Expanded(
      //             child: Card(
      //               child: Column(
      //                 children: [
      //                   // Image()
      //                   // Text()
      //                 ],
      //               ),
      //             ),
      //           ),
      //           Expanded(child: Card(child: Text("world"))),
      //         ],
      //       ),
      //     ],
      //   ),
      // ),
      body: vm.loading == true
          ? CircularProgressIndicator()
          : ListView.builder(
              itemBuilder: (context, index) {
                final data = vm.allProducts[index];
                return Column(children: [Text(data.name)]);
              },
              itemCount: vm.allProducts.length,
            ),
    );
  }
}
