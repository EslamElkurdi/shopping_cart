class Product {
  final int id;
  final String name;
  final double price;

  Product({required this.id, required this.name,required this.price});
}

final List<Product> demoProducts = [
  Product(id: 1, name: 'T-Shirt', price: 120),
  Product(id: 2, name: 'Sneakers', price: 350),
  Product(id: 3, name: 'Backpack', price: 299),
  Product(id: 4, name: 'Watch', price: 500)
];