import 'dart:async';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:vietqr_gen/vietqr_generator.dart';
import '../models/product.dart';
import 'payment_success_screen.dart';

class PaymentScreen extends StatefulWidget {
  final Map<String, int> cart;
  final double totalAmount;

  const PaymentScreen({super.key, required this.cart, required this.totalAmount});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  late String qrPayload;
  Timer? _paymentTimer;
  int _countdown = 300; // 5 phút countdown
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _generateQRCode();
    _startPaymentTimer();
  }

  @override
  void dispose() {
    _paymentTimer?.cancel();
    super.dispose();
  }

  void _generateQRCode() {
    try {
      // Tạo mô tả thanh toán
      final orderDescription = _generateOrderDescription();

      qrPayload = VietQR.generate(
        bank: Bank.mbBank,
        accountNumber: '107979795555',
        amount: widget.totalAmount,
        message: orderDescription,
      );
    } catch (e) {
      // Fallback nếu có lỗi
      qrPayload = VietQR.generate(
        bank: Bank.mbBank,
        accountNumber: '107979795555',
        amount: widget.totalAmount,
        message: 'Thanh toan don hang',
      );
    }
  }

  String _generateOrderDescription() {
    final items = <String>[];
    for (var entry in widget.cart.entries) {
      final product = ProductData.products.firstWhere((p) => p.id == entry.key);
      items.add('${product.name} x${entry.value}');
    }

    String description = 'Don hang: ${items.join(', ')}';
    // Giới hạn độ dài mô tả để phù hợp với QR code
    if (description.length > 50) {
      description = 'Don hang ${DateTime.now().millisecondsSinceEpoch % 10000}';
    }

    return description;
  }

  void _startPaymentTimer() {
    _paymentTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _countdown--;
      });

      if (_countdown <= 0) {
        timer.cancel();
        _showTimeoutDialog();
      }
    });
  }

  void _showTimeoutDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Hết thời gian thanh toán'),
        content: const Text('Thời gian thanh toán đã hết. Vui lòng thử lại.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pop();
            },
            child: const Text('Về trang chủ'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              setState(() {
                _countdown = 300;
                _generateQRCode();
                _startPaymentTimer();
              });
            },
            child: const Text('Tạo lại QR'),
          ),
        ],
      ),
    );
  }

  void _simulatePaymentSuccess() {
    if (_isProcessing) return;

    setState(() {
      _isProcessing = true;
    });

    // Hiển thị dialog loading
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Đang xử lý thanh toán...'),
          ],
        ),
      ),
    );

    // Simulate payment processing
    Timer(const Duration(seconds: 3), () {
      Navigator.of(context).pop(); // Đóng loading dialog
      _paymentTimer?.cancel();

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>
              PaymentSuccessScreen(cart: widget.cart, totalAmount: widget.totalAmount),
        ),
      );
    });
  }

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Thanh toán QR'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Thông tin đơn hàng
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Thông tin đơn hàng',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    ...widget.cart.entries.map((entry) {
                      final product = ProductData.products.firstWhere((p) => p.id == entry.key);
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(child: Text('${product.name} x${entry.value}')),
                            Text(
                              '${(product.price * entry.value).toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')} VND',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      );
                    }),
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Tổng cộng:',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          '${widget.totalAmount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')} VND',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Countdown timer
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _countdown <= 60 ? Colors.red.shade50 : Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: _countdown <= 60 ? Colors.red : Colors.blue),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.timer, color: _countdown <= 60 ? Colors.red : Colors.blue),
                  const SizedBox(width: 8),
                  Text(
                    'Thời gian còn lại: ${_formatTime(_countdown)}',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: _countdown <= 60 ? Colors.red : Colors.blue,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // QR Code
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const Text(
                      'Quét mã QR để thanh toán',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withValues(alpha: 0.3),
                            spreadRadius: 2,
                            blurRadius: 5,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: QrImageView(
                        data: qrPayload,
                        version: QrVersions.auto,
                        size: 250.0,
                        backgroundColor: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'MB Bank - 107979795555',
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Hướng dẫn
            Card(
              color: Colors.blue.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Hướng dẫn thanh toán:',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    const Text('1. Mở ứng dụng ngân hàng trên điện thoại'),
                    const Text('2. Chọn tính năng quét QR code'),
                    const Text('3. Quét mã QR ở trên'),
                    const Text('4. Xác nhận thông tin và thanh toán'),
                    const SizedBox(height: 16),
                    const Text(
                      'Lưu ý: Đơn hàng sẽ được xử lý sau khi nhận được thanh toán.',
                      style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Nút demo thanh toán thành công
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.orange),
              ),
              child: Column(
                children: [
                  const Text(
                    '🔧 Chế độ Demo',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Trong ứng dụng thực tế, hệ thống sẽ tự động xác nhận thanh toán. Nhấn nút bên dưới để mô phỏng thanh toán thành công.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: _isProcessing ? null : _simulatePaymentSuccess,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                    child: _isProcessing
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : const Text('✅ Mô phỏng thanh toán thành công'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
