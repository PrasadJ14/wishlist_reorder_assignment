import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wishlist_reorder_assignment/presentation/bloc/watchlist_bloc.dart';
import 'package:wishlist_reorder_assignment/presentation/bloc/watchlist_state.dart';
import 'package:wishlist_reorder_assignment/presentation/screen/sort_watchlist.dart';
import 'package:wishlist_reorder_assignment/presentation/widgets/stock_tile.dart';

class WatchlistPage extends StatelessWidget {
  final int watchlistId;

  const WatchlistPage({super.key, required this.watchlistId});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 5),
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BlocProvider.value(
                    value: context.read<WatchlistBloc>(),
                    child: SortWatchlist(),
                  ),
                ),
              );
            },
            style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all<Color>(
                Colors.grey.shade300,
              ),

              fixedSize: const MaterialStatePropertyAll(Size(98, 48)),
              shape: MaterialStateProperty.all<OutlinedBorder>(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.sort, color: Colors.black),
                SizedBox(width: 5),
                Text('Sort By', style: TextStyle(color: Colors.black)),
              ],
            ),
          ),
          SizedBox(height: 4),
          Divider(),

          Expanded(
            child: BlocBuilder<WatchlistBloc, WatchlistState>(
              builder: (context, state) {
                if (state is WatchlistLoaded) {
                  final stocks = state.stocks;
                  return ListView.separated(
                    separatorBuilder: (context, index) {
                      return Divider(color: Colors.grey.shade300);
                    },
                    itemCount: stocks.length,
                    itemBuilder: (context, index) {
                      final stock = stocks[index];
                      return StockTile(stock: stock);
                    },
                  );
                } else {
                  return Text('Error');
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
