import 'package:flutter/material.dart';
import '../models/product.dart';
import 'payment_screen.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final Map<String, int> _cart = {};

  void _addToCart(Product product) {
    setState(() {
      _cart[product.id] = (_cart[product.id] ?? 0) + 1;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Đã thêm ${product.name} vào giỏ hàng'),
        duration: const Duration(seconds: 1),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _removeFromCart(Product product) {
    setState(() {
      if (_cart[product.id] != null && _cart[product.id]! > 0) {
        _cart[product.id] = _cart[product.id]! - 1;
        if (_cart[product.id] == 0) {
          _cart.remove(product.id);
        }
      }
    });
  }

  double get _totalAmount {
    double total = 0;
    for (var entry in _cart.entries) {
      final product = ProductData.products.firstWhere((p) => p.id == entry.key);
      total += product.price * entry.value;
    }
    return total;
  }

  int get _totalItems {
    return _cart.values.fold(0, (sum, quantity) => sum + quantity);
  }

  void _proceedToPayment() {
    if (_cart.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vui lòng chọn ít nhất một sản phẩm'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            PaymentScreen(cart: _cart, totalAmount: _totalAmount),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // extendBodyBehindAppBar: true,
      // appBar: AppBar(
      //   title: const Text('Danh sách sản phẩm'),
      //   backgroundColor: Colors.blue,
      //   foregroundColor: Colors.white,
      //   actions: [
      //     if (_totalItems > 0)
      //       Stack(
      //         children: [
      //           IconButton(
      //             icon: const Icon(Icons.shopping_cart),
      //             onPressed: _proceedToPayment,
      //           ),
      //           Positioned(
      //             right: 6,
      //             top: 6,
      //             child: Container(
      //               padding: const EdgeInsets.all(2),
      //               decoration: BoxDecoration(
      //                 color: Colors.red,
      //                 borderRadius: BorderRadius.circular(10),
      //               ),
      //               constraints: const BoxConstraints(
      //                 minWidth: 16,
      //                 minHeight: 16,
      //               ),
      //               child: Text(
      //                 '$_totalItems',
      //                 style: const TextStyle(
      //                   color: Colors.white,
      //                   fontSize: 12,
      //                   fontWeight: FontWeight.bold,
      //                 ),
      //                 textAlign: TextAlign.center,
      //               ),
      //             ),
      //           ),
      //         ],
      //       ),
      //   ],
      // ),
      // body: Column(
      //   children: [
      //     if (_cart.isNotEmpty)
      //       Container(
      //         width: double.infinity,
      //         padding: const EdgeInsets.all(16),
      //         color: Colors.blue.shade50,
      //         child: Column(
      //           children: [
      //             Text(
      //               'Tổng cộng: ${_totalAmount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')} VND',
      //               style: const TextStyle(
      //                 fontSize: 18,
      //                 fontWeight: FontWeight.bold,
      //                 color: Colors.blue,
      //               ),
      //             ),
      //             const SizedBox(height: 8),
      //             ElevatedButton.icon(
      //               onPressed: _proceedToPayment,
      //               icon: const Icon(Icons.payment),
      //               label: const Text('Thanh toán'),
      //               style: ElevatedButton.styleFrom(
      //                 backgroundColor: Colors.green,
      //                 foregroundColor: Colors.white,
      //                 minimumSize: const Size(200, 45),
      //               ),
      //             ),
      //           ],
      //         ),
      //       ),
      //     Expanded(
      //       child: ListView.builder(
      //         padding: const EdgeInsets.all(16),
      //         itemCount: ProductData.products.length,
      //         itemBuilder: (context, index) {
      //           final product = ProductData.products[index];
      //           final quantity = _cart[product.id] ?? 0;

      //           return Card(
      //             margin: const EdgeInsets.only(bottom: 16),
      //             elevation: 1,
      //             child: Padding(
      //               padding: const EdgeInsets.all(16),
      //               child: Row(
      //                 children: [
      //                   // Icon sản phẩm
      //                   Container(
      //                     width: 60,
      //                     height: 60,
      //                     decoration: BoxDecoration(
      //                       color: Colors.grey.shade100,
      //                       borderRadius: BorderRadius.circular(8),
      //                     ),
      //                     child: Center(
      //                       child: Text(
      //                         product.imageUrl,
      //                         style: const TextStyle(fontSize: 30),
      //                       ),
      //                     ),
      //                   ),
      //                   const SizedBox(width: 16),
      //                   // Thông tin sản phẩm
      //                   Expanded(
      //                     child: Column(
      //                       crossAxisAlignment: CrossAxisAlignment.start,
      //                       children: [
      //                         Text(
      //                           product.name,
      //                           style: const TextStyle(
      //                             fontSize: 18,
      //                             fontWeight: FontWeight.bold,
      //                           ),
      //                         ),
      //                         const SizedBox(height: 4),
      //                         Text(
      //                           product.description,
      //                           style: TextStyle(
      //                             fontSize: 14,
      //                             color: Colors.grey.shade600,
      //                           ),
      //                         ),
      //                         const SizedBox(height: 8),
      //                         Text(
      //                           product.formattedPrice,
      //                           style: const TextStyle(
      //                             fontSize: 16,
      //                             fontWeight: FontWeight.bold,
      //                             color: Colors.green,
      //                           ),
      //                         ),
      //                       ],
      //                     ),
      //                   ),
      //                   // Nút thêm/bớt
      //                   Column(
      //                     children: [
      //                       if (quantity > 0) ...[
      //                         Row(
      //                           mainAxisSize: MainAxisSize.min,
      //                           children: [
      //                             IconButton(
      //                               onPressed: () => _removeFromCart(product),
      //                               icon: const Icon(
      //                                 Icons.remove_circle_outline,
      //                               ),
      //                               color: Colors.red,
      //                             ),
      //                             Text(
      //                               '$quantity',
      //                               style: const TextStyle(
      //                                 fontSize: 16,
      //                                 fontWeight: FontWeight.bold,
      //                               ),
      //                             ),
      //                             IconButton(
      //                               onPressed: () => _addToCart(product),
      //                               icon: const Icon(Icons.add_circle_outline),
      //                               color: Colors.green,
      //                             ),
      //                           ],
      //                         ),
      //                       ] else ...[
      //                         ElevatedButton.icon(
      //                           onPressed: () => _addToCart(product),
      //                           icon: const Icon(
      //                             Icons.add_shopping_cart,
      //                             size: 18,
      //                           ),
      //                           label: const Text('Thêm'),
      //                           style: ElevatedButton.styleFrom(
      //                             backgroundColor: Colors.blue,
      //                             foregroundColor: Colors.white,
      //                             minimumSize: const Size(80, 36),
      //                           ),
      //                         ),
      //                       ],
      //                     ],
      //                   ),
      //                 ],
      //               ),
      //             ),
      //           );
      //         },
      //       ),
      //     ),
      //   ],
      // ),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            title: const Text('Danh sách sản phẩm'),
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            actions: [
              if (_totalItems > 0)
                Stack(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.shopping_cart),
                      onPressed: _proceedToPayment,
                    ),
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        child: Text(
                          '$_totalItems',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              Column(
                children: [
                  if (_cart.isNotEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      color: Colors.blue.shade50,
                      child: Column(
                        children: [
                          Text(
                            'Tổng cộng: ${_totalAmount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')} VND',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                          const SizedBox(height: 8),
                          ElevatedButton.icon(
                            onPressed: _proceedToPayment,
                            icon: const Icon(Icons.payment),
                            label: const Text('Thanh toán'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                              minimumSize: const Size(200, 45),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ListView.builder(
                    shrinkWrap: true, // Add this line
                    physics: const NeverScrollableScrollPhysics(), // Add this line
                    padding: const EdgeInsets.all(16),
                    itemCount: ProductData.products.length,
                    itemBuilder: (context, index) {
                      final product = ProductData.products[index];
                      final quantity = _cart[product.id] ?? 0;

                      return Card(
                        margin: const EdgeInsets.only(bottom: 16),
                        elevation: 1,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              // Icon sản phẩm
                              Container(
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade100,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Center(
                                  child: Text(
                                    product.imageUrl,
                                    style: const TextStyle(fontSize: 30),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              // Thông tin sản phẩm
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product.name,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      product.description,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      product.formattedPrice,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.green,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              // Nút thêm/bớt
                              Column(
                                children: [
                                  if (quantity > 0) ...[
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          onPressed: () =>
                                              _removeFromCart(product),
                                          icon: const Icon(
                                            Icons.remove_circle_outline,
                                          ),
                                          color: Colors.red,
                                        ),
                                        Text(
                                          '$quantity',
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        IconButton(
                                          onPressed: () =>
                                              _addToCart(product),
                                          icon: const Icon(
                                            Icons.add_circle_outline,
                                          ),
                                          color: Colors.green,
                                        ),
                                      ],
                                    ),
                                  ] else ...[
                                    ElevatedButton.icon(
                                      onPressed: () => _addToCart(product),
                                      icon: const Icon(
                                        Icons.add_shopping_cart,
                                        size: 18,
                                      ),
                                      label: const Text('Thêm'),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.blue,
                                        foregroundColor: Colors.white,
                                        minimumSize: const Size(80, 36),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ]),
          ),
        ],
      ),
    );
  }
}
