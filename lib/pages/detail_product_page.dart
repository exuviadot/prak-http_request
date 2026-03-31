import 'package:flutter/material.dart';
import 'package:pert_http/api/api_service.dart';

class DetailProductPage extends StatefulWidget {
  final int productId;
  const DetailProductPage({super.key, required this.productId});

  @override
  State<DetailProductPage> createState() => _DetailProductPageState();
}

class _DetailProductPageState extends State<DetailProductPage> {
  Map<String, dynamic> product = {};
  bool isLoading = true;

  Future<void> fetchSingleProduct() async {
    final productData = await getSingleProduct(widget.productId);

    setState(() {
      product = productData;
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    fetchSingleProduct();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Produk'),
      ),

      body: isLoading
      ? const Center(child: CircularProgressIndicator())
      : SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              product['title'],
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Image.network(
              product['images'][0],
              width: 450,
            ),

            const SizedBox(height: 8),

            Text(
              '${product['price']} USD',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.blue,
              ),
            ),

            const SizedBox(height: 16),

            Text(
              'Kategori: ${product['category'][0].toUpperCase()}${product['category'].substring(1)}',
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 16),

            Text(
              'Deskripsi:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold
              ),
            ),

            const SizedBox(height: 8),

            Text(
              product['description'],
              style: TextStyle(
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}