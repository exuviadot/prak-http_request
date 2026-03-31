import 'package:flutter/material.dart';
import 'package:pert_http/api/api_service.dart';
import 'package:pert_http/pages/detail_product_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<dynamic> products = [];
  bool isLoading = true;

  Future<void> fetchProducts() async {
    try {
      final productData = await getProducts();

      setState(() {
        products = productData;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      // ignore: avoid_print
      print('Error: $e');
    }
  }

  @override
  void initState() {
    super.initState();
    fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoading
        ? const Center(child: CircularProgressIndicator())
        : ListView.builder(
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            
            return ListTile(
              title: Text(product['title']),
              subtitle: Text('${product['price']} USD'),
              leading: Image.network(
                product['images'][0],
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
              trailing: Icon(Icons.arrow_forward_ios, color: Colors.black54),
              onTap: () {
                Navigator.push(
                  context, 
                  MaterialPageRoute(builder: (context) => DetailProductPage(
                    productId: product['id']
                  )
                )
              );
            },
          );
        },
      ),
    );
  }
}