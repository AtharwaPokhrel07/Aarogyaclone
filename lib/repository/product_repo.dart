import 'package:aarogya/model/product_model.dart';

abstract class ProductRepo {
  Future<void> addProduct(String id, ProductModel model);
  Future<void> updateProduct(String id, ProductModel model);
  Future<void> deleteProduct(String id);
  Future<ProductModel> getProductById(String id);
  Future<List<ProductModel>> getAllProducts();
}