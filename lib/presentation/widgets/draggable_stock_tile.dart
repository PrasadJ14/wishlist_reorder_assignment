import 'package:flutter/material.dart';
import 'package:wishlist_reorder_assignment/data/model/stock_model.dart';

class DraggableStockTile extends StatelessWidget {
  final StockModel stock;
  final int index;
  const DraggableStockTile({super.key, required this.stock, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ReorderableDragStartListener(
              index: index,
              child: Icon(Icons.drag_handle),
            ),
            SizedBox(width: 10),
            Text(
              stock.name!,
              style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
            ),
            Spacer(),
            Icon(Icons.delete),
          ],
        ),
      ),
    );
  }
}
