import 'package:ai39d/model/product_model.dart';

abstract class ProductRepo {
  Future<void> addProduct(ProductModel model);
  Future<void> editProduct(String id, ProductModel model);
  Future<void> deleteProduct(String id);
  Future<ProductModel> getProductByID(String id);
  Future<List<ProductModel>> getAllProduct();
}