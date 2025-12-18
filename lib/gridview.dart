import 'package:flutter/material.dart';
import 'items.dart';
import 'itemlist.dart';

class GridViewPage extends StatefulWidget {
  const GridViewPage({super.key});

  @override
  State<GridViewPage> createState() => _GridViewPageState();
}

class _GridViewPageState extends State<GridViewPage> {
  List<ShoeItem> shoes = [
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

  void _showAddItemDialog() {
    final nameController = TextEditingController();
    final priceController = TextEditingController();
    final ratingController = TextEditingController();
    final soldController = TextEditingController();
    final locationController = TextEditingController();

    // Available images to alternate between
    final List<String> availableImages = ['images/af.jpg', 'images/nb530.jpg'];

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Add New Item'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Name',
                    hintText: 'Enter item name',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: priceController,
                  decoration: const InputDecoration(
                    labelText: 'Price',
                    hintText: 'e.g., P5000',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: ratingController,
                  decoration: const InputDecoration(
                    labelText: 'Rating',
                    hintText: 'e.g., 4.5',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: soldController,
                  decoration: const InputDecoration(
                    labelText: 'Sold',
                    hintText: 'e.g., 250',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: locationController,
                  decoration: const InputDecoration(
                    labelText: 'Location',
                    hintText: 'e.g., Philippines',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                nameController.dispose();
                priceController.dispose();
                ratingController.dispose();
                soldController.dispose();
                locationController.dispose();
              },
              child: const Text('CANCEL'),
            ),
            ElevatedButton(
              onPressed: () {
                // Validate inputs
                if (nameController.text.isEmpty ||
                    priceController.text.isEmpty ||
                    ratingController.text.isEmpty ||
                    soldController.text.isEmpty ||
                    locationController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please fill in all fields'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }

                // Parse numeric values
                double? rating = double.tryParse(ratingController.text);
                int? sold = int.tryParse(soldController.text);

                if (rating == null || sold == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please enter valid rating and sold values'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }

                // Use existing images, alternate between them
                final imagePath = availableImages[shoes.length % availableImages.length];

                // Create new item
                final newItem = ShoeItem(
                  name: nameController.text,
                  imagePath: imagePath,
                  price: priceController.text,
                  rating: rating,
                  sold: sold,
                  location: locationController.text,
                );

                // Add to list
                setState(() {
                  shoes.add(newItem);
                });

                // Close dialog and dispose controllers
                Navigator.of(context).pop();
                nameController.dispose();
                priceController.dispose();
                ratingController.dispose();
                soldController.dispose();
                locationController.dispose();

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Item added successfully!'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text('SAVE'),
            ),
          ],
        );
      },
    );
  }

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
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.white),
            onPressed: _showAddItemDialog,
            tooltip: 'Add New Item',
          ),
        ],
      ),
      body: shoes.isEmpty
          ? const Center(child: Text('No items to display'))
          : GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16.0,
                mainAxisSpacing: 16.0,
                childAspectRatio: 0.7,
              ),
              padding: const EdgeInsets.all(16.0),
              itemCount: shoes.length,
              itemBuilder: (context, index) {
                return ItemCard(item: shoes[index]);
              },
            ),
    );
  }
}
