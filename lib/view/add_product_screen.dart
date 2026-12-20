import 'dart:io';

import 'package:ai39d/model/product_model.dart';
import 'package:ai39d/viewmodel/image_view_model.dart';
import 'package:ai39d/viewmodel/product_view_model.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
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

  final picker = ImagePicker();
  File? _pickedImage;

  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final imageVm = context.read<ImageViewModel>();
      if (widget.productId != null) {
        await context.read<ProductViewModel>().getProductById(widget.productId);
        imageVm.setImageUrl(context.read<ProductViewModel>().product?.image);
      } else {
        imageVm.setImageUrl(null);
      }
    });
    super.initState();
  }

  Future<void> _pickImage() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return;

    setState(() {
      _pickedImage = File(picked.path);
    });

    await context.read<ImageViewModel>().uploadImage(picked.path);
  }

  Widget _buildImagePreview(ImageViewModel imageVm) {
    if (imageVm.loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_pickedImage != null) {
      return Image.file(_pickedImage!, fit: BoxFit.cover);
    }
    if (imageVm.imageUrl != null && imageVm.imageUrl!.isNotEmpty) {
      return Image.network(imageVm.imageUrl!, fit: BoxFit.cover);
    }
    return Image.asset("assets/images/placeholder.jpg");
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProductViewModel>();
    final imageVm = context.watch<ImageViewModel>();
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          GestureDetector(
            onTap: imageVm.loading ? null : _pickImage,
            child: Container(
              height: 150,
              width: 150,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                border: Border.all(),
                borderRadius: BorderRadius.circular(8),
              ),
              child: _buildImagePreview(imageVm),
            ),
          ),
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
          SizedBox(height: 15),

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
          SizedBox(height: 15),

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
          SizedBox(height: 15),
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
                      if (imageVm.loading) {
                        Fluttertoast.showToast(
                          msg: "Please wait, image is uploading",
                        );
                        return;
                      }
                      if (widget.productId == null) {
                        final model = ProductModel(
                          id: "",
                          image: imageVm.imageUrl,
                          name: nameController.text,
                          price: double.parse(priceController.text),
                          desc: descController.text,
                        );
                        final success = await vm.addProduct(model);
                        if (success) {
                          Fluttertoast.showToast(
                            msg: "Product added succussfully",
                          );

                          Navigator.pop(context);
                        } else {
                          Fluttertoast.showToast(msg: vm.error.toString());
                        }
                      } else {
                        //update
                      }
                    },
                    child: Text(
                      widget.productId == null
                          ? "Add Product"
                          : "Update Product",
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}
