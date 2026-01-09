import 'package:http/http.dart' as http;

class CartService {
  static const String baseUrl = "http://localhost:8080";

  Future<void> addToCart(int productId) async {
    await http.get(
      Uri.parse(
        "$baseUrl?action=add_to_cart&product_id=$productId&quantity=1",
      ),
    );
  }
}
