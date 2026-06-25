import 'package:flutter/material.dart';
import '../../../models/grocery.dart';
class GroceryTile extends StatelessWidget {
  const GroceryTile({super.key, required this.grocery});

  final GroceryItem grocery;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(width: 24, height: 24, color: grocery.category.color),
      title: Text(grocery.name),
      trailing: Text(grocery.quantity.toString()),
    );
  }
}
