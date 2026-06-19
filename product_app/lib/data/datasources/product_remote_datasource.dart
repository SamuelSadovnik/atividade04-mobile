import 'package:product_app/core/network/http_client.dart';
import 'package:product_app/data/models/product_model.dart';

class ProductRemoteDatasource {
  final HttpClient client;

  ProductRemoteDatasource(this.client);

  Future<List<ProductModel>> getProducts() async {
    final response = await client.get(
      "https://dummyjson.com/products",
    );
    final List data = response.data["products"];
    return data.map((json) => ProductModel.fromJson(json)).toList();
  }
}
