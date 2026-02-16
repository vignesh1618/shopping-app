import 'package:flutter/material.dart';

class ShoppingPage extends StatefulWidget {
  const ShoppingPage({super.key});

  @override
  State<ShoppingPage> createState() => _ShoppingPageState();
}

class _ShoppingPageState extends State<ShoppingPage> {
  final List<Map<String, dynamic>> allProducts = [
    {
      "name": "Running Shoes",
      "price": "2499",
      "image": "assets/images/shoes.png",
      "fabric": "Mesh & Synthetic",
      "care": "Machine Wash",
      "origin": "Imported",
      "closure": "Lace Up",
      "about": [
        "HOODED DESIGN - Classic fleece styling for maximum comfort.",
        "BREATHABLE MESH - Keeps your feet cool during long runs.",
        "DURABLE GRIP - Rubber outsole for anti-slip traction."
      ]
    },
    {
      "name": "Luxury Watch",
      "price": "4999",
      "image": "assets/images/watch.png",
      "fabric": "Stainless Steel",
      "care": "Wipe with Clean Cloth",
      "origin": "Japan",
      "closure": "Deployment Clasp",
      "about": [
        "WATER RESISTANT - Suitable for splashes and brief immersion.",
        "SCRATCH PROOF - Sapphire glass protection.",
        "PREMIUM FINISH - Elegant design for formal occasions."
      ]
    },
    {
      "name": "Leather Bag",
      "price": "1850",
      "image": "assets/images/bag.png",
      "fabric": "Genuine Leather",
      "care": "Leather Cleaner Only",
      "origin": "India",
      "closure": "Zipper",
      "about": [
        "SPACIOUS - Multiple compartments for laptops and tablets.",
        "GENUINE LEATHER - High-quality material for long life.",
        "ERGONOMIC STRAP - Padded for comfort during travel."
      ]
    },
    {
      "name": "Sun Glasses",
      "price": "799",
      "image": "assets/images/glass.png",
      "fabric": "Polycarbonate",
      "care": "Microfiber Cloth",
      "origin": "Italy",
      "closure": "Foldable",
      "about": [
        "UV PROTECTION - Blocks 100% of harmful UVA/UVB rays.",
        "LIGHTWEIGHT FRAME - Comfortable for all-day wear.",
        "STYLISH DESIGN - Perfect for casual and outdoor outings."
      ]
    },
    {
      "name": "Cotton T-Shirt",
      "price": "599",
      "image": "assets/images/shirt.png",
      "fabric": "100% Cotton",
      "care": "Machine Wash Cold",
      "origin": "India",
      "closure": "Pull On",
      "about": [
        "SOFT FABRIC - Breathable cotton for maximum comfort.",
        "REGULAR FIT - Standard sizing for a relaxed feel.",
        "VIBRANT COLORS - High-quality dye that doesn't fade."
      ]
    },
    {
      "name": "Bluetooth Earbuds",
      "price": "1299",
      "image": "assets/images/buds.png",
      "fabric": "Hard Plastic",
      "care": "Dry Cloth Wipe",
      "origin": "China",
      "closure": "Magnetic Case",
      "about": [
        "NOISE CANCELING - Blocks ambient noise for clear audio.",
        "LONG BATTERY - Up to 20 hours of total playtime.",
        "FAST CHARGING - 10 mins charge for 2 hours of music."
      ]
    },
    {
      "name": "Smart Phone",
      "price": "15999",
      "image": "assets/images/phone.png",
      "fabric": "Glass & Aluminum",
      "care": "Screen Protector Recommended",
      "origin": "South Korea",
      "closure": "Biometric Lock",
      "about": [
        "108MP CAMERA - Crystal clear photography in low light.",
        "AMOLED DISPLAY - Vibrant 120Hz refresh rate screen.",
        "FAST PROCESSOR - Lag-free gaming and multitasking."
      ]
    },
    {
      "name": "Gaming Mouse",
      "price": "950",
      "image": "assets/images/mouse.png",
      "fabric": "ABS Plastic",
      "care": "Air Dusting",
      "origin": "Taiwan",
      "closure": "USB Wired",
      "about": [
        "RGB LIGHTING - Customizable colors for gaming setup.",
        "ADJUSTABLE DPI - High precision tracking for gaming.",
        "ERGONOMIC DESIGN - Reduces hand fatigue during long use."
      ]
    },
  ];

  List<Map<String, dynamic>> displayedProducts = [];

  @override
  void initState() {
    super.initState();
    displayedProducts = allProducts;
  }

  void filterSearch(String query) {
    setState(() {
      displayedProducts = allProducts
          .where((product) =>
              product['name']!.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0E0E0),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            const Text("Flipkart", style: TextStyle(color: Color(0xFF2874F0), fontWeight: FontWeight.bold, fontSize: 22, fontStyle: FontStyle.italic)),
            const SizedBox(width: 4),
            const Icon(Icons.shopping_bag, color: Color(0xFFFF9F00), size: 20),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextField(
              onChanged: (value) => filterSearch(value),
              decoration: InputDecoration(
                filled: true, fillColor: Colors.white, hintText: "Search product...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 0.7,
                ),
                itemCount: displayedProducts.length,
                itemBuilder: (context, index) {
                  return ProductCard(
                    key: ValueKey(displayedProducts[index]['name']),
                    product: displayedProducts[index],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductCard extends StatefulWidget {
  final Map<String, dynamic> product;

  const ProductCard({super.key, required this.product});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => ProductDetailsPage(product: widget.product)));
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Image.asset(
                widget.product['image'],
                fit: BoxFit.cover, width: double.infinity,
                errorBuilder: (context, error, stackTrace) => Container(color: Colors.grey[300], child: const Icon(Icons.broken_image, size: 40, color: Colors.grey)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("₹${widget.product['price']}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text(widget.product['name'], maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13, color: Colors.black87)),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () { if (quantity > 1) setState(() => quantity--); },
                        child: Container(padding: const EdgeInsets.all(4), decoration: BoxDecoration(border: Border.all(color: Colors.grey), borderRadius: BorderRadius.circular(4)), child: const Icon(Icons.remove, size: 14)),
                      ),
                      Text("$quantity", style: const TextStyle(fontWeight: FontWeight.bold)),
                      GestureDetector(
                        onTap: () => setState(() { quantity++; }),
                        child: Container(padding: const EdgeInsets.all(4), decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(4)), child: const Icon(Icons.add, size: 14, color: Colors.white)),
                      ),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class ProductDetailsPage extends StatelessWidget {
  final Map<String, dynamic> product;

  const ProductDetailsPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, elevation: 1, iconTheme: const IconThemeData(color: Colors.black)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(height: 300, width: double.infinity, color: Colors.grey[100], child: Image.asset(product['image'], fit: BoxFit.contain)),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product['name'], style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text("₹${product['price']}", style: const TextStyle(fontSize: 22, color: Colors.green, fontWeight: FontWeight.bold)),
                  
                  const Padding(padding: EdgeInsets.symmetric(vertical: 15), child: Divider()),

                  const Text("Product details", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 15),
                  _buildSpecRow("Fabric type", product['fabric']),
                  _buildSpecRow("Care instructions", product['care']),
                  _buildSpecRow("Origin", product['origin']),
                  _buildSpecRow("Closure type", product['closure']),

                  const Padding(padding: EdgeInsets.symmetric(vertical: 15), child: Divider()),

                  const Text("About this item", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 15),
                  ... (product['about'] as List<String>).map((item) => Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(" • ", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                        Expanded(child: Text(item, style: const TextStyle(fontSize: 15, height: 1.4, color: Colors.black87))),
                      ],
                    ),
                  )).toList(),

                  const SizedBox(height: 40),
                  Row(
                    children: [
                      Expanded(child: ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFF9F00), padding: const EdgeInsets.symmetric(vertical: 15)), child: const Text("ADD TO CART", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)))),
                      const SizedBox(width: 10),
                      Expanded(child: ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFB641B), padding: const EdgeInsets.symmetric(vertical: 15)), child: const Text("BUY NOW", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)))),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          SizedBox(width: 140, child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15))),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 15, color: Colors.black87))),
        ],
      ),
    );
  }
}