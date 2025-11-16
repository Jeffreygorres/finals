import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';
import 'product_detail_screen.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          autofocus: true,
          decoration: const InputDecoration(
            hintText: "Search products...",
            border: InputBorder.none,
          ),
          onChanged: (value) {
            provider.searchProducts(value);
          },
        ),
      ),

      body: provider.searchResults.isEmpty
          ? const Center(
        child: Text("Type to search products..."),
      )
          : ListView.builder(
        itemCount: provider.searchResults.length,
        itemBuilder: (context, index) {
          final product = provider.searchResults[index];

          return ListTile(
            leading: Image.network(
              product.imageUrl,
              width: 60,
              fit: BoxFit.cover,
            ),
            title: Text(product.name),
            subtitle: Text("₱${product.price}"),
            onTap: () {
              // Open your ProductDetailScreen
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductDetailScreen(
                    productId: product.id,
                    productData: {
                      "name": product.name,
                      "description": product.description,
                      "imageUrl": product.imageUrl,
                      "price": product.price,
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}