import 'package:flutter/material.dart';

class ProductListing extends StatelessWidget {
  const ProductListing({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> products = [
      {
        "name": "Headphone",
        "price": "2000",
        "image": "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400",
        "rating": "5.0",
      },
      {
        "name": "Laptop",
        "price": "49999",
        "image": "https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=400",
        "rating": "4.0",
      },
      {
        "name": "Mobile",
        "price": "12999",
        "image": "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=400",
        "rating": "4.5",
      },
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text("Products"),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          mainAxisExtent: 230,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          return Card(
            color: Colors.white,
            margin: EdgeInsets.all(8),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.network(
                    products[index]["image"],
                    width: 120,
                    height: 120,
                    fit: BoxFit.contain,
                  ),
                  SizedBox(height: 8),
                  SizedBox(height: 8),
                  Text(
                    products[index]["name"],
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 5),
                  Text(
                    products[index]["price"],
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Rating ${products[index]["rating"]}",
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
