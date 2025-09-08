// class Product {
//   final String id;
//   final String name;
//   final String description;
//   final double price;
//   final String imageUrl;

//   const Product({
//     required this.id,
//     required this.name,
//     required this.description,
//     required this.price,
//     required this.imageUrl,
//   });

//   // Định dạng giá tiền VND
//   String get formattedPrice {
//     return '${price.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')} VND';
//   }
// }

// // Dữ liệu mẫu sản phẩm
// class ProductData {
//   static List<Product> products = [
//     const Product(
//       id: '1',
//       name: 'Cà phê Espresso',
//       description: 'Cà phê espresso đậm đà, thơm ngon',
//       price: 5000,
//       imageUrl: '☕',
//     ),
//     const Product(
//       id: '2',
//       name: 'Bánh mì thịt nướng',
//       description: 'Bánh mì giòn với thịt nướng thơm lừng',
//       price: 25000,
//       imageUrl: '🥖',
//     ),
//     const Product(
//       id: '3',
//       name: 'Phở bò',
//       description: 'Phở bò truyền thống Hà Nội',
//       price: 60000,
//       imageUrl: '🍜',
//     ),
//     const Product(
//       id: '4',
//       name: 'Trà sữa trân châu',
//       description: 'Trà sữa ngọt ngào với trân châu dai',
//       price: 45000,
//       imageUrl: '🧋',
//     ),
//     const Product(
//       id: '5',
//       name: 'Pizza Margherita',
//       description: 'Pizza cổ điển với cà chua và phô mai',
//       price: 120000,
//       imageUrl: '🍕',
//     ),
//   ];
// }
class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
  });
  String get formattedPrice {
    return '${price.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')} VND';
  }
}

class ProductData {
  static List<Product> products = [
    const Product(
      id: '1',
      name: 'caf phee',
      description: 'ca phe la phai tinh',
      price: 5000,
      imageUrl: '☕',
    ),
  ];
}
