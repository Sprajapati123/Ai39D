import 'package:ai39d/model/product_model.dart';
import 'package:ai39d/repo/product_repo.dart';
import 'package:flutter/material.dart';

class ProductViewModel extends ChangeNotifier{
  final ProductRepo _productRepo;

  ProductViewModel({required ProductRepo productRepo}): _productRepo = productRepo;

  ProductModel? _product;
  ProductModel? get product => _product;

  List<ProductModel> _allProducts = [];
  List<ProductModel> get allProducts => _allProducts;

  bool _loading = false;
  bool get loading => _loading;

  setLoading(bool value){
    _loading = value;
    notifyListeners();
  }

  String? _error = "";
  String? get error=> _error;

  setError(String? value){
    _error = value;
    notifyListeners();
  }

  Future<bool> addProduct(ProductModel model) async{
    setLoading(true);
    setError(null);
    try{
      await _productRepo.addProduct(model);
      return true;
    }on Exception catch(e){
      setError(e.toString());
      return false;
    }finally{
      setLoading(false);
    }
  }


  Future<void> updateProduct(String id,ProductModel model) async{
    setLoading(true);
    setError(null);
    try{
      await _productRepo.editProduct(id,model);
    }on Exception catch(e){
      setError(e.toString());
    }finally{
      setLoading(false);
    }
  }


  Future<void> deleteProduct(String id) async{
    setLoading(true);
    setError(null);
    try{
      await _productRepo.deleteProduct(id);
    }on Exception catch(e){
      setError(e.toString());
    }finally{
      setLoading(false);
    }
  }


  Future<void> getProductById(String id) async{
    setLoading(true);
    setError(null);
    try{
      final res = await _productRepo.getProductByID(id);
      _product = res;
    }on Exception catch(e){
      setError(e.toString());
    }finally{
      setLoading(false);
    }
  }

  Future<void> getAllProduct() async{
    setLoading(true);
    setError(null);
    try{
      final res = await _productRepo.getAllProduct();
      _allProducts = res;
    }on Exception catch(e){
      setError(e.toString());
    }finally{
      setLoading(false);
    }
  }
}