import 'package:flutter/material.dart';
import 'package:w13_crud/W13_CRUD/ui/groceries/tab/groceries.dart';
import 'package:w13_crud/W13_CRUD/ui/groceries/tab/search.dart';

class GroceryDetail extends StatefulWidget {
  final String groceryId;

  const GroceryDetail({
    super.key,
    required this.groceryId,
    });

  @override
  State<GroceryDetail> createState() => _GroceryDetailState();

}
enum GroceryTab { searchTab, groceryTab}

class _GroceryDetailState extends State<GroceryDetail> {
  GroceryTab _groceryTab = GroceryTab.groceryTab;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  IndexedStack(
        index: _groceryTab.index,
        children: [
          Groceries(groceriesId: widget.groceryId),
          Search(searchId: widget.groceryId),
          ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _groceryTab.index,
        selectedItemColor: Colors.red,
        onTap: (index) {
          setState(() {
            _groceryTab = GroceryTab.values[index];
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.local_grocery_store),
            label: 'Groceries',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search), 
            label: 'Search'),
          
        ],
      ),
    );
  }
}