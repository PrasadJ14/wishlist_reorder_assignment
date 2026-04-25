import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wishlist_reorder_assignment/presentation/bloc/watchlist_bloc.dart';
import 'package:wishlist_reorder_assignment/presentation/bloc/watchlist_event.dart';
import 'package:wishlist_reorder_assignment/presentation/bloc/watchlist_state.dart';
import 'package:wishlist_reorder_assignment/presentation/widgets/draggable_stock_tile.dart';

class SortWatchlist extends StatelessWidget {
  const SortWatchlist({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(title: Text('Edit'), backgroundColor: Colors.white),
        body: Container(
          padding: EdgeInsets.all(12),
          child: Column(
            children: [
              Container(
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  controller: TextEditingController(text: 'Watchlist 1'),
                  onChanged: (value) {},
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 15,
                      horizontal: 15,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.grey[300]!,
                        width: 1,
                        style: BorderStyle.solid,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        style: BorderStyle.solid,
                      ),
                    ),
                    hintText: '',

                    suffixIcon: Container(
                      padding: const EdgeInsets.all(10),
                      child: Icon(Icons.edit),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Expanded(
                child: BlocBuilder<WatchlistBloc, WatchlistState>(
                  builder: (context, state) {
                    if (state is WatchlistLoaded) {
                      final stocks = state.stocks;
                      return ReorderableListView.builder(
                        itemCount: stocks.length,

                        itemBuilder: (context, index) {
                          final stock = state.stocks[index];
                          return DraggableStockTile(
                            key: ValueKey(stock.name!),
                            stock: stock,
                            index: index,
                          );
                        },

                        onReorder: (int oldIndex, int newIndex) {
                          context.read<WatchlistBloc>().add(
                            ReorderWatchlist(
                              oldIndex: oldIndex,
                              newIndex: newIndex,
                            ),
                          );
                        },
                      );
                    }
                    return Text('no data');
                  },
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ButtonStyle(
                  shape: MaterialStateProperty.all<OutlinedBorder>(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4.0),
                    ),
                  ),
                ),
                child: Container(
                  padding: EdgeInsets.all(12),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Edit Other Watchlist',
                    style: TextStyle(color: Colors.black),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context); // no need to send list
                },
                style: ButtonStyle(
                  shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4.0),
                    ),
                  ),
                ),
                child: Container(
                  padding: EdgeInsets.all(14),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(),
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.black,
                  ),
                  child: Text(
                    'Save Watchlist',
                    style: TextStyle(color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
