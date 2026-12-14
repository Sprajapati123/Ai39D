import 'package:ai39d/model/product_model.dart';
import 'package:ai39d/viewmodel/product_view_model.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class AddProductScreen extends StatefulWidget {
  final productId;
  const AddProductScreen({super.key, this.productId});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProductViewModel>();
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          TextFormField(
            controller: nameController,
            decoration: InputDecoration(
              hint: Text("Enter product name"),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(width: 1, color: Colors.transparent),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(width: 1, color: Colors.blue),
              ),
              filled: true,
              fillColor: Colors.grey.shade200,
            ),
          ),
          SizedBox(height: 15,),
          TextFormField(
            controller: priceController,
            decoration: InputDecoration(
              hint: Text("Enter product price"),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(width: 1, color: Colors.transparent),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(width: 1, color: Colors.blue),
              ),
              filled: true,
              fillColor: Colors.grey.shade200,
            ),
          ),
          SizedBox(height: 15,),

          TextFormField(
            controller: descController,
            decoration: InputDecoration(
              hint: Text("Enter product desc"),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(width: 1, color: Colors.transparent),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(width: 1, color: Colors.blue),
              ),
              filled: true,
              fillColor: Colors.grey.shade200,
            ),
          ),
          SizedBox(height: 15,),
          vm.loading == true
              ? CircularProgressIndicator()
              : SizedBox(
            height: 50,
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              onPressed: () async {
                if(widget.productId == null){
                  final model = ProductModel(id: "", name: nameController.text, price: double.parse(priceController.text), desc: descController.text);
                  final success = await vm.addProduct(
                      model
                  );
                  if (success) {

                    Fluttertoast.showToast(msg: "Product added succussfully");

                    Navigator.pop(context);
                  } else {
                    Fluttertoast.showToast(msg: vm.error.toString());
                  }
                }else{
                  //update
                }

              },
              child: Text(widget.productId == null ? "Add Product" : "Update Product"),
            ),
          ),
        ],
      ),
    );
  }
}
