import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MiAppFruteria());
}

class Product {
  final String name;
  final String imageUrl;
  final double price;

  const Product({
    required this.name,
    required this.imageUrl,
    required this.price,
  });
}

class FruteriaMenuModel extends ChangeNotifier {
  final List<Product> _products = const [
    Product(
      name: "Naranja",
      imageUrl: "https://raw.githubusercontent.com/emma-ortiz/imagenes-flutter/refs/heads/main/naranja.jpg",
      price: 1.50,
    ),
    Product(
      name: "Coco",
      imageUrl: "https://raw.githubusercontent.com/emma-ortiz/imagenes-flutter/refs/heads/main/coc.jpg",
      price: 2.75,
    ),
    Product(
      name: "Calabaza",
      imageUrl: "https://raw.githubusercontent.com/emma-ortiz/imagenes-flutter/refs/heads/main/calabaza.jpg",
      price: 3.20,
    ),
    Product(
      name: "Cereza",
      imageUrl: "https://raw.githubusercontent.com/emma-ortiz/imagenes-flutter/refs/heads/main/cereza.jpg",
      price: 4.99,
    ),
  ];

  final List<Product> _cart = [];

  // Color definitions
  final Color colorIconos = Colors.brown;
  final Color colorLima = Colors.lime;
  final Color colorTextoBoton = Colors.black;
  final Color colorVerde = Colors.green.shade700;

  List<Product> get products => List<Product>.unmodifiable(_products);
  List<Product> get cart => List<Product>.unmodifiable(_cart);
  int get cartItemCount => _cart.length;

  void addToCart(Product product) {
    _cart.add(product);
    notifyListeners();
    print("Added ${product.name} to cart. Total items: ${cartItemCount}");
  }

  void onPersonIconPressed() {
    print("Person icon pressed!");
  }

  void onMenuIconPressed() {
    print("Menu icon pressed!");
  }

  void onCartIconPressed() {
    print("Cart icon pressed! Current items: ${cart.map((p) => p.name).toList()}");
  }
}

class MiAppFruteria extends StatelessWidget {
  const MiAppFruteria({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => FruteriaMenuModel(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: Colors.white,
          useMaterial3: true,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            elevation: 0,
          ),
        ),
        home: const PaginaMenuVirtual(),
      ),
    );
  }
}

class PaginaMenuVirtual extends StatelessWidget {
  const PaginaMenuVirtual({super.key});

  @override
  Widget build(BuildContext context) {
    final FruteriaMenuModel model = context.watch<FruteriaMenuModel>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Olivos Verdes",
          style: GoogleFonts.pacifico(
            color: model.colorVerde,
            fontSize: 20,
          ),
        ),
        actions: <Widget>[
          IconButton(
            onPressed: model.onPersonIconPressed,
            icon: Icon(Icons.person, color: model.colorIconos, size: 30),
          ),
          Stack(
            children: <Widget>[
              
              if (model.cartItemCount > 0)
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 18,
                      minHeight: 18,
                    ),
                    child: Text(
                      '${model.cartItemCount}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          IconButton(
            onPressed: model.onMenuIconPressed,
            icon: Icon(Icons.menu, color: model.colorIconos, size: 30),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: Text(
              "Menú Virtual",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: model.colorLima,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 20.0),
              mainAxisSpacing: 30.0,
              crossAxisSpacing: 30.0,
              childAspectRatio: 0.65,
              children: model.products.map<Widget>((Product product) {
                return ProductCard(
                  product: product,
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({
    required this.product,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final FruteriaMenuModel model = context.watch<FruteriaMenuModel>();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                product.imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          product.name,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: model.colorVerde,
          ),
        ),
        Text(
          '\$${product.price.toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: model.colorVerde,
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 35,
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: model.colorLima,
              foregroundColor: model.colorTextoBoton,
              elevation: 0,
              padding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            onPressed: () {
              model.addToCart(product);
            },
            child: const Text(
              "Comprar",
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }
}