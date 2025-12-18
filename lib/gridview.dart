import 'package:flutter/material.dart';
import 'items.dart';
import 'itemlist.dart';

class GridViewPage extends StatefulWidget {
  const GridViewPage({super.key});

  @override
  State<GridViewPage> createState() => _GridViewPageState();
}

class _GridViewPageState extends State<GridViewPage> {
  final List<ShoeItem> shoes = [
    ShoeItem(
      name: 'Nike Airforce',
      imagePath: 'images/af.jpg',
      price: 'P5000',
      rating: 4.5,
      sold: 250,
      location: 'Philippines',
    ),
    ShoeItem(
      name: 'New Balance 530',
      imagePath: 'images/nb530.jpg',
      price: 'P4500',
      rating: 4.0,
      sold: 180,
      location: 'Philippines',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple.shade50,
      appBar: AppBar(
        title: const Text(
          'Gridview of Items',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
        elevation: 0,
      ),
      body: shoes.isEmpty
          ? const Center(child: Text('No items to display'))
          : GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.all(16.0),
              crossAxisSpacing: 16.0,
              mainAxisSpacing: 16.0,
              childAspectRatio: 0.7,
              children: shoes.map((shoe) => ItemCard(item: shoe)).toList(),
            ),
    );
  }
}
