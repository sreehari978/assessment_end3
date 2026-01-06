
class ApiService {
  
  static const String _baseUrl = 'https://dummyjson.com/products?limit=10';
  
  get http => null;
  
  get json => null;

  Future<List<Product>> fetchProducts() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> productsJson = data['products'];
      
      return productsJson
          .map((json) => Product.fromJson(json))
          .toList();
    } else {
      throw Exception('Failed to load products. Status Code: ${response.statusCode}');
    }
  }
}
class Product {
  final int id;
  final String name;
  final double price;
  final String imageUrl;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['title'] ?? 'No Name',
      price: (json['price'] as num).toDouble(),
      imageUrl: json['thumbnail'] ?? 'https://via.placeholder.com/150',
    );
  }
}