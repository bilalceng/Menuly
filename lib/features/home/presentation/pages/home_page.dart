import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:menuly/features/home/presentation/widgets/category_button_widget.dart';
import 'package:menuly/features/home/presentation/widgets/home_header_widget.dart';
import 'package:menuly/features/home/presentation/widgets/menu_list_item_widget.dart';
import 'package:menuly/features/home/presentation/widgets/product_card_widget.dart';
import 'package:menuly/features/home/presentation/widgets/search_bar_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HomeHeaderWidget(
                title: "Menuly",
                subtitle: "Menuly Menü",
              ),

              const SearchBarWidget(),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Popüler Ürünler", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text("Tümünü Gör", style: TextStyle(color: Colors.blue.shade700, fontWeight: FontWeight.w500)),
                  ],
                ),
              ),

              // Hero Card
              const ProductCardWidget(
                title: "Humus",
                price: "150₺",
                imagePath: "assets/images/humus.jpg",
              ),

              // Categories List
              SizedBox(
                height: 110,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(left: 20),
                  children: [
                    CategoryButtonWidget(icon: Icons.restaurant, label: "Başlangıçlar", isSelected: true, onTap: () {}),
                    CategoryButtonWidget(icon: Icons.lunch_dining, label: "Ana Yemekler", onTap: () {}),
                    CategoryButtonWidget(icon: Icons.eco, label: "Salatalar", onTap: () {}),
                    CategoryButtonWidget(icon: Icons.cake, label: "Tatlılar", onTap: () {}),
                  ],
                ),
              ),

              const Padding(
                padding: EdgeInsets.fromLTRB(20, 20, 20, 10),
                child: Text("Başlangıçlar", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),

              // Menu Items
              const MenuListItemWidget(
                title: "Bruschetta",
                description: "Domates, zeytinyağı ve fesleğenli kızarmış ekmek.",
                price: "120 TL",
                imagePath: "assets/images/bruchetta.jpg",
              ),
              const MenuListItemWidget(
                title: "Çıtır Soğan Halkası",
                description: "Altın sarısı çıtır kaplama.",
                price: "110 TL",
                imagePath: "assets/images/onion_rings.jpg",
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){},
        backgroundColor: Colors.blue,
        child: const Icon(Icons.nightlight_round, color: Colors.white),
      ),
    );
  }
}