import 'package:ai39d/model/product_model.dart';
import 'package:ai39d/model/user_model.dart';
import 'package:ai39d/repo/product_repo.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ProductRepoImpl implements ProductRepo {
  final FirebaseFirestore firestore;

  ProductRepoImpl({FirebaseFirestore? db})
    : firestore = db ?? FirebaseFirestore.instance;

  late final CollectionReference<Map<String, dynamic>>
                                        collection = firestore
                                                     .collection("products");

  @override
  Future<void> addProduct(ProductModel model) async {
    final id = collection.doc().id;
    model.id = id;
    return await collection.doc(model.id).set(model.toMap());
  }

  @override
  Future<List<ProductModel>> getAllProduct() async {
    final res = await collection.get();
    final List<ProductModel> _allProducts = [];

    for (int i = 0; i < res.docs.length; i++) {
      _allProducts.add(ProductModel.fromMap(res.docs[i].data()));
    }

    return _allProducts;
  }

  @override
  Future<ProductModel> getProductByID(String id) async {
    final res = await collection.doc(id).get();
    final product = res.data();
    if (product == null) {
      throw Exception("unable to fetch");
    }
    return ProductModel.fromMap(product);
  }

  @override
  Future<void> deleteProduct(String id) async {
    return await collection.doc(id).delete();
  }

  @override
  Future<void> editProduct(String id, ProductModel model) async {
    return await collection.doc(model.id).update(model.toMap());
  }
}
